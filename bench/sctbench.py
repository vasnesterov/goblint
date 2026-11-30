#!/usr/bin/env python3
"""Prepare SCTBench (Tasks 2 and 3): the 31 single-file C programs with a known concurrency bug.

  1. Fetch SCTBench at the pinned commit (only its benchmarks/ folder).
  2. Take the C programs listed in benchmarks/buggy.txt from the three single-file groups.
  3. For each write an item, data/sctbench/items/sNN/:
        src/prog.c   a neutral copy: comments removed, the benchmark's name removed from the text
        item.json    how to analyse and run it (same format as for the real programs)
        tsan/prog, plain/prog   ThreadSanitizer and normal builds
     and, outside the items, data/sctbench/names.json (sNN -> original name). Systems never see the names.

Usage: bench/sctbench.py
"""
import json
import pathlib
import re
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "lib"))
sys.path.insert(0, str(ROOT / "bench"))
from common import BUILD_IMAGE, docker_run  # noqa: E402
from svcomp import strip_comments  # noqa: E402

SCT = ROOT / "third_party/sctbench"
OUT = ROOT / "data/sctbench"
REPO = "https://github.com/mc-imperial/sctbench.git"
COMMIT = "d59ab26ddaedcd575ffb6a1f5e9711f7d6d2d9f2"
GROUPS = ("concurrent-software-benchmarks", "inspect_examples", "inspect_benchmarks")


def fetch():
    if not (SCT / ".git").exists():
        SCT.parent.mkdir(parents=True, exist_ok=True)
        subprocess.run(["git", "clone", "--filter=blob:none", "--no-checkout", REPO, str(SCT)], check=True)
        subprocess.run(["git", "-C", str(SCT), "sparse-checkout", "set", "--cone", "benchmarks"], check=True)
    # Always check out: after a --no-checkout clone HEAD may already name the pinned commit with no files on disk.
    subprocess.run(["git", "-C", str(SCT), "checkout", "-q", COMMIT], check=True)


def main():
    fetch()
    bench = SCT / "benchmarks"
    progs = []
    for line in (bench / "buggy.txt").read_text().splitlines():
        if line.strip() and not line.startswith("#"):
            group, name, threads = line.split()[:3]
            if group in GROUPS and (bench / group / f"{name}.c").exists():
                progs.append((group, name, int(threads)))
    names = {}
    for n, (group, name, threads) in enumerate(progs, 1):
        sid = f"s{n:02d}"
        src = (bench / group / f"{name}.c").read_text(errors="replace")
        m = re.search(r"args\s*:(.*)", src.splitlines()[0])     # the benchmark's own arguments, in a comment
        args = m.group(1).strip().replace("{NUMTHREADS}", str(threads)).replace("{OUTFILE}", "output.txt") if m else ""
        text = strip_comments(src)
        # Some programs are preprocessed and keep line markers that name the original file: blank them, so that
        # Goblint, ThreadSanitizer and the agents all see the same file name and line numbers.
        text = re.sub(r'(?m)^[ \t]*#[ \t]*(?:line[ \t]+)?\d+[ \t]+"[^"\n]*".*$', "", text)
        for w in sorted({name, name.replace("_bad", ""), name.replace("_sat", "")}, key=len, reverse=True):
            if len(w) >= 4:
                text = text.replace(w, "prog")
        d = OUT / "items" / sid
        (d / "src").mkdir(parents=True, exist_ok=True)
        (d / "src/prog.c").write_text(text)
        for inc in re.findall(r'(?m)^\s*#\s*include\s*"([^"]+)"', text):      # local headers the program includes
            if (bench / group / inc).exists():
                (d / "src" / inc).write_text(strip_comments((bench / group / inc).read_text(errors="replace")))
        item = {"id": sid, "kind": "file", "src": f"data/sctbench/items/{sid}/src", "mount": f"/src/{sid}",
                "goblint_input": "prog.c", "goblint_libs": [], "binary": "prog",
                "tsan_dir": f"data/sctbench/items/{sid}/tsan", "plain_dir": f"data/sctbench/items/{sid}/plain",
                "run_args": args}
        (d / "item.json").write_text(json.dumps(item, indent=1) + "\n")
        for kind, flags in (("tsan", "-fsanitize=thread -g -O1"), ("plain", "-g -O1")):
            (d / kind).mkdir(exist_ok=True)
            rc, out, _ = docker_run(BUILD_IMAGE, ["bash", "-c", f"cd /src/{sid} && gcc {flags} -w -pthread prog.c -o /out/prog -lm"],
                                    mounts=[(d / "src", f"/src/{sid}", "ro"), (d / kind, "/out", "rw")], timeout=120)
            if rc != 0:
                print(f"{sid} ({name}): {kind} build FAILED\n{out[-500:]}")
        names[sid] = {"name": name, "group": group, "threads": threads}
    (OUT / "names.json").write_text(json.dumps(names, indent=1) + "\n")
    print(f"prepared {len(names)} SCTBench items in {OUT / 'items'}")


if __name__ == "__main__":
    main()
