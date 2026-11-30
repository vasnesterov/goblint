"""LLM-free Task 3 systems: existing tools wrapped so that each turns its best input into a test script.

afl / afl_program   AFL++ fuzzes the command line (argv fuzzing preload) of an AFL-instrumented copy of the
                    program, run inside a fixed set of files (a copy of the source tree plus two compressed
                    files). Every input AFL++ keeps is then replayed once against the TSan build; the inputs
                    whose replay reports a race on the target become the script (each replayed a few times).
                    The scripts run in race-build.
rr_chaos            The script runs the TSan build under `rr record --chaos` (randomised schedules) again and
                    again, as often as fits in one run's time limit. Single-file programs only (no inputs to
                    choose). rr needs performance counters, which the Task 3 sandbox provides (lib/trigger.py).
"""
from __future__ import annotations

import json
import pathlib
import re
import shutil
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent / "lib"))
import trigger  # noqa: E402
import tsan  # noqa: E402
from common import ROOT, docker_run  # noqa: E402

TOOLS_IMAGE = "race-tools"
REPLAY_JOBS = 3          # parallel TSan replays inside one container
CPUS = "0-3"             # every tool container is pinned to these cores (taskset), as the machine is shared
REPS = 3                 # times a script replays each chosen input (fewer if that would exceed SCRIPT_SECS)
SCRIPT_SECS = 30
MAX_REPLAY = 3000        # most AFL++ inputs replayed per program
MAX_SEEDS = 150

# How to build an AFL-instrumented copy of each real program, in a copy of its source tree (cwd).
AFL_BUILD = {
    "ag": "(make distclean >/dev/null 2>&1 || true); ./autogen.sh && CC=afl-clang-fast ./configure -q "
          "&& make clean >/dev/null && make -j2 && cp ag /out/ag",
    "pigz": "make clean >/dev/null; make -j2 CC=afl-clang-fast pigz && cp pigz /out/pigz",
}

# The fixed set of files a fuzzed command line runs in: shell code that fills ./env from the source mount.
ENV_SH = r"""mkenv() {
  rm -rf env && mkdir env && cp -r {mount}/. env/ && chmod -R u+w env
  f=$(find env -name '*.c' | sort | head -1)
  gzip -c "$f" >env/sample.gz && xz -c "$f" >env/sample.xz
}
"""


def _paths(item_dir: pathlib.Path):
    """(item dict, cache dir for tool builds: data/<bench>/tools/<item>)."""
    item = tsan.load_item(item_dir)
    bench = pathlib.Path(item_dir).resolve().parent.parent.name
    return item, ROOT / "data" / bench / "tools" / item["id"]


def _afl_binary(item: dict, cache: pathlib.Path) -> pathlib.Path:
    """Build (once) the AFL-instrumented binary of a real program; returns its path."""
    b = cache / "afl" / item["binary"]
    if b.exists():
        return b
    if item["id"] not in AFL_BUILD:
        raise ValueError(f"no AFL++ build recipe for {item['id']}")
    src = cache / "afl-src"
    if src.exists():
        shutil.rmtree(src)
    shutil.copytree(item["src"], src, symlinks=True)
    b.parent.mkdir(parents=True, exist_ok=True)
    rc, out, _ = docker_run(TOOLS_IMAGE, ["bash", "-c", AFL_BUILD[item["id"]]], timeout=1200, memory="2g",
                            mounts=[(src, item["mount"], "rw"), (b.parent, "/out", "rw")], workdir=item["mount"])
    if rc != 0 or not b.exists():
        raise RuntimeError(f"AFL++ build of {item['id']} failed:\n{out[-2000:]}")
    shutil.rmtree(src)
    return b


def _bash_word(arg: bytes) -> str:
    """Quote one argument for bash with $'...' (works for any bytes)."""
    if arg and re.fullmatch(rb"[A-Za-z0-9_./=:,+@%-]+", arg):
        return arg.decode()
    return "$'" + "".join(chr(c) if 32 <= c < 127 and c not in b"'\\" else f"\\x{c:02x}" for c in arg) + "'"


def _argv(data: bytes) -> list[bytes]:
    """The argv the AFL++ argv-fuzzing preload builds from one input (argv[0] included)."""
    data = data[:99998]
    out = []
    for part in data.split(b"\0"):
        if not part:
            break
        out.append(b"" if part == b"\x02" else part)
    return out


def _afl_script(item: dict, argvs: list[list[bytes]], note: str, reps: int = REPS) -> str:
    """Test script: rebuild the file set and run the TSan build on each command line `reps` times."""
    lines = [f"# {note}", ENV_SH.replace("{mount}", item["mount"]),
             'run() { mkenv; (cd env && timeout 20 "$BIN" "$@" </dev/null >/dev/null 2>&1); }',
             f"for i in $(seq 1 {reps}); do"]
    lines += ["  run " + " ".join(_bash_word(a) for a in argv[1:]) for argv in argvs]
    lines.append("done")
    return "\n".join(lines) + "\n"


def _seeds(item: dict, plain: str, seed_dir: pathlib.Path, dict_file: pathlib.Path):
    """Seeds and a dictionary from the option names in the program's --help text."""
    _, out, _ = docker_run("race-build", ["bash", "-c", f"{plain} --help; {plain} -h"], timeout=60,
                            mounts=[(item["plain_dir"], "/bin/p", "ro")])
    opts = sorted(set(re.findall(r"(?<![\w-])(--?[A-Za-z0-9][\w-]*)", out)))
    seed_dir.mkdir(parents=True, exist_ok=True)
    name = item["binary"].encode()
    argvs = [[name, b"x", b"."], [name, b"sample.gz"]]
    argvs += [[name, o.encode(), b"x", b"."] for o in opts] + [[name, o.encode(), b"sample.gz"] for o in opts]
    for i, a in enumerate(argvs[:MAX_SEEDS]):
        (seed_dir / f"s{i:03d}").write_bytes(b"\0".join(a) + b"\0\0")
    toks = opts + [".", "sample.gz", "sample.xz", "x", "1", "8", "\\x00"]
    dict_file.write_text("".join(f'"{t}"\n' if t.startswith("\\") else f'"{json.dumps(t)[1:-1]}"\n' for t in toks))
    return len(opts)


def _replay(item: dict, scripts: list[str], work: pathlib.Path, timeout: int = 40) -> list[tuple[set, float]]:
    """Run each script once against the TSan build (REPLAY_JOBS at a time). Returns (race keys, seconds) of each."""
    if work.exists():
        shutil.rmtree(work)
    (work / "s").mkdir(parents=True)
    for i, s in enumerate(scripts):
        (work / "s" / f"{i}.sh").write_text(s)
    one = ("d=/w/r/$1; mkdir -p $d /tmp/x/$1; cd /tmp/x/$1; t=$(date +%s%N); "
           f"TSAN_OPTIONS=\"halt_on_error=0 history_size=7 log_path=$d/tsan\" timeout -k 5 {timeout} "
           "setarch -R bash /w/s/$1.sh >/dev/null 2>&1; echo $(( ($(date +%s%N) - t) / 1000000 )) >$d/ms; "
           "rm -rf /tmp/x/$1")
    drive = f"seq 0 {len(scripts) - 1} | taskset -c {CPUS} xargs -P {REPLAY_JOBS} -I{{}} bash -c '{one}' _ {{}}"
    mounts = [(item["tsan_dir"], "/bin/t", "ro"), (work, "/w", "rw"), (item["src"], item["mount"], "ro")]
    docker_run("race-build", ["bash", "-c", drive], mounts=mounts, env={"BIN": f"/bin/t/{item['binary']}"},
               memory="3g", timeout=len(scripts) * (timeout + 5) // REPLAY_JOBS + 120, tsan=True)
    res = []
    for i in range(len(scripts)):
        d = work / "r" / str(i)
        text = "".join(p.read_text(errors="replace") for p in sorted(d.glob("tsan*")))
        ms = (d / "ms").read_text().strip() if (d / "ms").exists() else ""
        res.append(({k for k in map(tsan.race_key, tsan.parse(text, item["mount"])) if k},
                    int(ms) / 1000 if ms.isdigit() else float(timeout)))
    return res


def afl_program(item_dir: pathlib.Path, targets: list[dict], out: pathlib.Path, minutes: float) -> dict:
    """One AFL++ campaign for a program, shared by its targets. Returns {target id: {script, meta}}.

    About 60% of the time fuzzes, the rest replays the kept inputs under TSan.
    """
    t0 = time.time()
    item, cache = _paths(item_dir)
    if item["id"] not in AFL_BUILD:                # no fuzzing set-up for this program
        return {t["id"]: {"script": None, "meta": {"secs": 0, "detail": "not applicable to this program"}}
                for t in targets}
    out = pathlib.Path(out)
    if out.exists():
        shutil.rmtree(out)
    out.mkdir(parents=True)
    binary = _afl_binary(item, cache)
    n_opts = _seeds(item, f"/bin/p/{item['binary']}", out / "seeds", out / "argv.dict")
    fuzz_secs = max(30, int(minutes * 60 * 0.6 - (time.time() - t0)))
    # The preload reads argv from stdin before main, so AFL++'s fork server cannot be used (AFL_NO_FORKSRV).
    # The file set is read-only while fuzzing, so that no input changes it for the next one.
    fuzz = (ENV_SH.replace("{mount}", item["mount"])
            + "mkdir -p /tmp/w && cd /tmp/w && mkenv && chmod -R a-w env && cd env && "
            "AFL_NO_UI=1 AFL_NO_FORKSRV=1 AFL_PRELOAD=/usr/local/lib/afl/argvfuzz64.so "
            f"taskset -c {CPUS} afl-fuzz -i /o/seeds -o /o/afl -x /o/argv.dict -t 2000 -V {fuzz_secs} "
            f"-- /a/{item['binary']}")
    mounts = [(binary.parent, "/a", "ro"), (out, "/o", "rw"), (item["src"], item["mount"], "ro")]
    rc, log, _ = docker_run(TOOLS_IMAGE, ["bash", "-c", fuzz], timeout=fuzz_secs + 300, memory="2g", mounts=mounts)
    (out / "afl.log").write_text(log)
    inputs = sorted(p for d in ("queue", "crashes", "hangs") for p in (out / "afl/default" / d).glob("id:*"))
    by_argv = {}
    for p in inputs:
        a = tuple(_argv(p.read_bytes()))
        if len(a) > 1:
            by_argv[a] = by_argv.get(a, False) or ",orig:" in p.name
    argvs = sorted(map(list, by_argv), key=lambda a: sum(map(len, a)))[:MAX_REPLAY]
    replays = _replay(item, [_afl_script(item, [a], "replay", reps=1) for a in argvs], out / "replay")
    detail = {"afl_rc": rc, "help_options": n_opts, "inputs": len(inputs), "replayed": len(argvs),
              "races_seen": sorted(set().union(*(k for k, _ in replays))) if replays else []}
    secs = round(time.time() - t0)
    res = {}
    for t in targets:
        found = sorted((s, a) for a, (k, s) in zip(argvs, replays) if any(trigger.race_hits_target(r, t) for r in k))
        hits = [a for _, a in found[:3]]
        reps = max(1, min(REPS, int(SCRIPT_SECS / max(0.1, sum(s for s, _ in found[:3]))))) if found else 0
        script = _afl_script(item, hits, f"AFL++ inputs for target {t['id']}, replayed against the TSan build",
                             reps) if hits else None
        n_seed = sum(by_argv[tuple(a)] for a in hits)
        res[t["id"]] = {"script": script, "meta": {"secs": secs, "detail": dict(detail, hitting_inputs=len(hits),
                                                                                 of_them_seeds=n_seed)}}
    (out / "result.json").write_text(json.dumps(res, indent=1))
    return res


def afl(item_dir: pathlib.Path, target: dict, out: pathlib.Path, minutes: float = 30) -> dict:
    """AFL++ for one target (afl_program with a single target)."""
    return afl_program(item_dir, [target], out, minutes)[target["id"]]


def rr_chaos(item_dir: pathlib.Path, target: dict, out: pathlib.Path, minutes: float = 30) -> dict:
    """rr chaos mode for one target: a script that reruns the program under rr's randomised scheduler.

    Nothing is searched: chaos mode draws a new schedule on every run, so the script just runs as often as fits.
    """
    item = tsan.load_item(item_dir)
    if item["kind"] != "file":                     # a real program would also need inputs, which rr does not choose
        return {"script": None, "meta": {"secs": 0, "detail": "not applicable: the program needs inputs"}}
    budget = trigger.run_timeout(item) - 3         # the whole script must fit in one run's time limit
    script = (f"# rr chaos mode: run the TSan build under randomised schedules, up to 10 times in {budget} s\n"
              f"n=0; while [ $SECONDS -lt {budget - 4} ] && [ $n -lt 10 ]; do n=$((n+1))\n"
              f"  _RR_TRACE_DIR=/tmp/w/rr timeout -k 1 4 rr record --chaos \"$BIN\" {item['run_args']} "
              ">/dev/null 2>&1 </dev/null\n  rm -rf /tmp/w/rr\ndone\n")
    return {"script": script, "meta": {"secs": 0, "detail": "no search: rr draws a new schedule on every run"}}
