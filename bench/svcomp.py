#!/usr/bin/env python3
"""Prepare the SV-COMP NoDataRace benchmark (Task 1).

  1. Fetch sv-benchmarks at the pinned commit (only the folders that hold NoDataRace tasks).
  2. List every task whose .yml names the no-data-race property (folders called `todo` are skipped): 1,227 tasks.
  3. Pick the tasks to use: a random sample with a fixed seed (default 100), or all of them.
  4. For each picked task write the input that every system gets:
        data/svcomp/items/<id>/task.c|.i   a neutral copy: comments and line markers removed, the original
                                           file name removed from the text; line numbers are unchanged
        data/svcomp/items/<id>/task.json   {"file": ..., "data_model": "ILP32" | "LP64"}
     and, outside the item directories, data/svcomp/truth.json with the expected verdict of each item.
     Systems never see truth.json, the .yml, the original name or the folder.

Usage: bench/svcomp.py [--sample 100 | --all] [--seed 6215]
"""
import argparse
import json
import pathlib
import random
import re
import shutil
import subprocess

ROOT = pathlib.Path(__file__).resolve().parent.parent
SVB = ROOT / "third_party/sv-benchmarks"
OUT = ROOT / "data/svcomp"
REPO = "https://gitlab.com/sosy-lab/benchmarking/sv-benchmarks.git"
COMMIT = "67f8e5a354f9016ae7c014c99d08ec216da32b14"
FOLDERS = """goblint-regression ldv-linux-3.14-races ldv-races libvsync properties pthread pthread-C-DAC
pthread-array-bounds pthread-atomic pthread-atomic-qualifier pthread-barrier pthread-barrier-phases pthread-complex
pthread-deagle pthread-deagle-mutants pthread-deep-loop pthread-divine pthread-driver-races pthread-ext
pthread-ext-mutants pthread-ilp32-twins pthread-join-result pthread-lit pthread-lit-mutants pthread-locked-creation
pthread-lp64 pthread-lp64-twins pthread-memsafety pthread-nondet pthread-once pthread-overflow pthread-protocols
pthread-race-challenges pthread-race-patterns pthread-recursive-mutex pthread-static-bound pthread-theta
pthread-thread-pool pthread-wmm weaver weaver-mutants""".split()


def fetch():
    if not (SVB / ".git").exists():
        SVB.parent.mkdir(parents=True, exist_ok=True)
        subprocess.run(["git", "clone", "--filter=blob:none", "--no-checkout", REPO, str(SVB)], check=True)
        subprocess.run(["git", "-C", str(SVB), "sparse-checkout", "set", "--cone"] + [f"c/{f}" for f in FOLDERS],
                       check=True)
    # Always check out: after a --no-checkout clone HEAD may already name the pinned commit with no files on disk.
    if subprocess.run(["git", "-C", str(SVB), "cat-file", "-e", COMMIT + "^{commit}"], capture_output=True).returncode:
        subprocess.run(["git", "-C", str(SVB), "fetch", "-q", "origin", COMMIT], check=True)
    subprocess.run(["git", "-C", str(SVB), "checkout", "-q", COMMIT], check=True)


def list_tasks():
    tasks = []
    for yml in sorted((SVB / "c").rglob("*.yml")):
        if "todo" in yml.parts:
            continue
        text = yml.read_text(errors="replace")
        m = re.search(r"property_file:\s*\S*no-data-race\.prp\s*\n\s*expected_verdict:\s*(true|false)", text)
        if not m:
            continue
        f = re.search(r"input_files:\s*'?([^'\n]+)'?", text).group(1).strip()
        dm = re.search(r"data_model:\s*(\w+)", text).group(1)
        tasks.append({"yml": str(yml.relative_to(SVB)), "file": str((yml.parent / f).relative_to(SVB)),
                      "folder": yml.parent.name, "data_model": dm,
                      "truth": "no race" if m.group(1) == "true" else "race"})
    return tasks


def strip_comments(src: str) -> str:
    """Remove C comments, keeping every newline so that line numbers do not change."""
    out, i, n = [], 0, len(src)
    while i < n:
        c = src[i]
        if c in "\"'":                                  # string or character literal: copy as is
            j = i + 1
            while j < n and src[j] != c:
                j += 2 if src[j] == "\\" else 1
            out.append(src[i:j + 1])
            i = j + 1
        elif src.startswith("//", i):
            j = src.find("\n", i)
            j = n if j < 0 else j
            while j < n and src[j - 1] == "\\":         # a line comment continued with a backslash
                out.append("\n")
                k = src.find("\n", j + 1)
                j = n if k < 0 else k
            i = j
        elif src.startswith("/*", i):
            j = src.find("*/", i + 2)
            j = n if j < 0 else j + 2
            out.append(" " + "\n" * src.count("\n", i, j))
            i = j
        else:
            out.append(c)
            i += 1
    return "".join(out)


def neutral(src: str, orig: pathlib.Path) -> str:
    src = strip_comments(src)
    src = re.sub(r"(?m)^[ \t]*#[ \t]*(?:line[ \t]+)?\d+[ \t]+\"[^\"\n]*\".*$", "", src)   # line markers
    for name in sorted({orig.name, orig.stem, orig.stem.replace("-", "_")}, key=len, reverse=True):
        if len(name) >= 4:
            src = src.replace(name, "task")
    return src


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    g = ap.add_mutually_exclusive_group()
    g.add_argument("--sample", type=int, default=100)
    g.add_argument("--all", action="store_true")
    ap.add_argument("--seed", type=int, default=6215)
    a = ap.parse_args()

    fetch()
    tasks = list_tasks()
    picked = tasks if a.all else random.Random(a.seed).sample(tasks, a.sample)
    # Ids are positions in a seeded shuffle of the full list, so they say nothing about the task.
    order = list(range(len(tasks)))
    random.Random(a.seed + 1).shuffle(order)
    ident = {tasks[k]["yml"]: f"t{pos:04d}" for pos, k in enumerate(order)}

    if (OUT / "items").exists():
        shutil.rmtree(OUT / "items")
    truth = {}
    for t in sorted(picked, key=lambda t: ident[t["yml"]]):
        tid, orig = ident[t["yml"]], SVB / t["file"]
        d = OUT / "items" / tid
        d.mkdir(parents=True)
        fname = "task" + orig.suffix
        (d / fname).write_text(neutral(orig.read_text(errors="replace"), orig))
        (d / "task.json").write_text(json.dumps({"file": fname, "data_model": t["data_model"]}) + "\n")
        truth[tid] = {"truth": t["truth"], "original": t["file"], "folder": t["folder"]}
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / "truth.json").write_text(json.dumps(truth, indent=1) + "\n")
    n_race = sum(1 for v in truth.values() if v["truth"] == "race")
    print(f"sv-benchmarks {COMMIT[:8]}: {len(tasks)} NoDataRace tasks "
          f"({sum(t['truth'] == 'race' for t in tasks)} with a race); "
          f"prepared {len(truth)} items ({n_race} with a race) in {OUT / 'items'}")


if __name__ == "__main__":
    main()
