"""Run a test script against a ThreadSanitizer build in a sandbox, and read the races TSan reports.

A *test script* is a bash script. Each run of it gets:
  - an empty writable working directory (/tmp/w), new for every run;
  - $BIN  = the ThreadSanitizer build of the program, $PLAIN = the normal build (when there is one);
  - the program's source, read-only, at the item's mount point (for example /src/ag);
  - no network (loopback works), 2 GB of memory, a time limit (60 s per run for the real programs, 15 s for the
    single-file programs), and ASLR switched off (TSan needs that here).
TSan writes one log per process; all logs of a run are read.

A *race* is identified by the unordered pair of its two access sites. The site of an access is the first frame
of its stack that lies in the program's own source: (file relative to the source root, line).
"""
from __future__ import annotations

import pathlib
import re

from common import BUILD_IMAGE, ROOT, docker_run, read_json, remove_tree

_FRAME = re.compile(r"^\s+#\d+ (?P<func>\S+) (?P<file>\S+?):(?P<line>\d+)(?::\d+)? \(")
_ACCESS = re.compile(r"^\s+(?:Previous )?(?P<atomic>[Aa]tomic )?(?P<op>[Rr]ead|[Ww]rite) of size (?P<size>\d+) at "
                     r"0x(?P<addr>[0-9a-f]+) by (?P<thread>main thread|thread T\d+)")
_GLOBAL = re.compile(r"Location is global '(?P<name>[^']*)' (?:of size \d+ )?at 0x(?P<base>[0-9a-f]+)")
_HEAP = re.compile(r"Location is heap block of size \d+ at 0x(?P<base>[0-9a-f]+)")


def load_item(item_dir) -> dict:
    """Read item.json; paths in it are relative to the repository root."""
    it = read_json(pathlib.Path(item_dir) / "item.json")
    for k in ("src", "tsan_dir", "plain_dir"):
        if it.get(k):
            it[k] = str(ROOT / it[k])
    return it


def _rel(path: str, prefix: str):
    """Path relative to the source root, or None if the frame is not in the program's own source."""
    if path.startswith(prefix):
        return path[len(prefix):]
    if path.startswith("/") or path.startswith("..") or "libsanitizer" in path:
        return None
    return path[2:] if path.startswith("./") else path


def parse(text: str, mount: str) -> list[dict]:
    """Data-race reports in TSan output: [{sites: [(file, line) or None, ...], ops: [...], where}].

    `where` names the memory location the race is on, as far as TSan tells: `global:<name>+<offset>`, or
    `heap:<allocation call stack in the program's source>+<offset>`, or None (stack, thread-local, unknown).
    Only races on memory count: TSan's reports about a file descriptor (one thread closes a descriptor number
    that another thread reuses) are left out, and so are its other kinds of warning (use after free, lock order).
    """
    prefix = mount.rstrip("/") + "/"
    reports = []
    for block in text.split("==================\n"):
        if "WARNING: ThreadSanitizer: data race" not in block:
            continue
        accesses, cur, where, alloc = [], None, None, None
        for line in block.splitlines():
            m = _ACCESS.match(line)
            if m:
                cur = {"op": ("atomic " if m["atomic"] else "") + m["op"].lower(), "thread": m["thread"],
                       "addr": int(m["addr"], 16), "frames": []}
                accesses.append(cur)
                continue
            f = _FRAME.match(line)
            if f and cur is not None:
                cur["frames"].append((f["file"], int(f["line"])))
                continue
            if f and alloc is not None and not alloc["done"]:
                alloc["frames"].append((f["file"], int(f["line"])))
                continue
            if not line.strip():
                cur = None
                if alloc is not None and alloc["frames"]:
                    alloc["done"] = True
            g, h = _GLOBAL.search(line), _HEAP.search(line)
            if g and accesses:
                where = f"global:{g['name']}+{accesses[0]['addr'] - int(g['base'], 16)}"
            elif h and accesses:
                alloc = {"offset": accesses[0]["addr"] - int(h["base"], 16), "frames": [], "done": False}
        if alloc is not None:
            stack = "<".join(f"{_rel(fl, prefix)}:{ln}" for fl, ln in alloc["frames"] if _rel(fl, prefix))
            where = f"heap:{stack}+{alloc['offset']}"
        sites = []
        for a in accesses[:2]:
            sites.append(next(((_rel(fl, prefix), ln) for fl, ln in a["frames"] if _rel(fl, prefix)), None))
        if len(sites) == 2 and "Location is file descriptor" not in block:
            reports.append({"sites": sites, "ops": [a["op"] for a in accesses[:2]], "where": where})
    return reports


def race_key(report) -> str | None:
    """`file:line <-> file:line`, sorted; None if a site is outside the program's source."""
    if any(s is None for s in report["sites"]):
        return None
    return " <-> ".join(sorted(f"{f}:{ln}" for f, ln in report["sites"]))


_DRIVER = r"""
set -u
runs=$1; tmo=$2
for i in $(seq 1 "$runs"); do
  d=/out/run$i; mkdir -p "$d"
  rm -rf /tmp/w; mkdir -p /tmp/w; cd /tmp/w
  TSAN_OPTIONS="halt_on_error=0 history_size=7 second_deadlock_stack=1 log_path=$d/tsan ${EXTRA_TSAN_OPTIONS:-}" \
    timeout --kill-after=5 "$tmo" setarch -R bash /t/test.sh >"$d/stdout" 2>"$d/stderr" </dev/null
  echo $? >"$d/rc"
done
"""


def run_script(item: dict, script: str, out: pathlib.Path, *, runs=20, timeout=60, image=BUILD_IMAGE,
               extra_mounts=(), env=None, perf=False) -> list[dict]:
    """Run a test script `runs` times. Returns per run {rc, races: {key: ops}, reports, stdout_tail, stderr_tail}.

    Everything is kept under `out` (in/, run1/ ...), which is wiped first.
    perf=True: the sandbox also allows `rr` (see common.docker_run).
    """
    out = pathlib.Path(out)
    if out.exists():
        remove_tree(out)
    (out / "in").mkdir(parents=True)
    (out / "in/test.sh").write_text(script)
    (out / "in/driver.sh").write_text(_DRIVER)
    mounts = [(item["tsan_dir"], "/bin/t", "ro"), (out / "in", "/t", "ro"), (out, "/out", "rw"),
              (item["src"], item["mount"], "ro")] + list(extra_mounts)
    e = {"BIN": f"/bin/t/{item['binary']}"}
    if item.get("plain_dir"):
        mounts.append((item["plain_dir"], "/bin/p", "ro"))
        e["PLAIN"] = f"/bin/p/{item['binary']}"
    e.update(env or {})
    docker_run(image, ["bash", "/t/driver.sh", str(runs), str(timeout)], mounts=mounts, env=e, memory="2g",
               timeout=runs * (timeout + 10) + 30, tsan=True, perf=perf)
    res = []
    for i in range(1, runs + 1):
        d = out / f"run{i}"
        text = "".join(p.read_text(errors="replace") for p in sorted(d.glob("tsan*"))) if d.exists() else ""
        rd = lambda n: (d / n).read_text(errors="replace") if (d / n).exists() else ""   # noqa: E731
        reports = parse(text, item["mount"])
        races = {}
        for r in reports:
            k = race_key(r)
            if k:
                races[k] = r["ops"]
        res.append({"rc": rd("rc").strip(), "races": races, "n_reports": len(reports),
                    "stdout_tail": rd("stdout")[-1200:], "stderr_tail": rd("stderr")[-1200:]})
    return res


def locations_in_run(run_dir, mount: str) -> dict:
    """The same as locations_in, for the logs of one run."""
    locs = {}
    for f in sorted(pathlib.Path(run_dir).glob("tsan*")):
        for r in parse(f.read_text(errors="replace"), mount):
            k = race_key(r)
            if k:
                locs.setdefault(r["where"] or f"pair:{k}", set()).add(k)
    return locs


def locations_in(logs_dir, mount: str) -> dict:
    """Read every TSan log under logs_dir (run*/tsan*): memory location -> set of race keys seen on it.

    A race whose location TSan does not name becomes its own location, `pair:<race key>`.
    """
    locs = {}
    for d in sorted(pathlib.Path(logs_dir).glob("run*")):
        for loc, keys in locations_in_run(d, mount).items():
            locs.setdefault(loc, set()).update(keys)
    return locs


def race_counts(results) -> dict:
    """race key -> number of runs in which it was reported."""
    counts = {}
    for r in results:
        for k in r["races"]:
            counts[k] = counts.get(k, 0) + 1
    return counts
