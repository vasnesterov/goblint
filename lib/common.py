"""Shared helpers: paths, Docker runs, a resource guard, and a parallel map."""
from __future__ import annotations

import concurrent.futures as cf
import json
import os
import pathlib
import random
import shutil
import subprocess
import time
import uuid

ROOT = pathlib.Path(__file__).resolve().parent.parent
DATA = ROOT / "data"
RUNS = ROOT / "runs"
GOBLINT_IMAGE = "race-goblint"
BUILD_IMAGE = "race-build"

# Other work shares this machine. Jobs wait while free memory is low or the CPUs are contended, and all
# containers run with a low CPU weight, so the other work keeps priority. Contention is read from the kernel's
# pressure figure (the share of time in which some task waited for a CPU); the load average is not used, because
# the test programs start many threads and inflate it.
MIN_AVAIL_GB = float(os.environ.get("RACE_MIN_AVAIL_GB", 5))
MAX_PRESSURE = float(os.environ.get("RACE_MAX_PRESSURE", 35))      # percent, 10-second average


def read_json(path):
    return json.loads(pathlib.Path(path).read_text())


def write_json(path, obj):
    path = pathlib.Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_suffix(path.suffix + ".tmp")
    tmp.write_text(json.dumps(obj, indent=1) + "\n")
    tmp.replace(path)


def avail_gb() -> float:
    for line in open("/proc/meminfo"):
        if line.startswith("MemAvailable:"):
            return int(line.split()[1]) / 1e6
    return 0.0


def cpu_pressure() -> float:
    try:
        line = open("/proc/pressure/cpu").readline()          # some avg10=4.95 avg60=...
        return float(line.split("avg10=")[1].split()[0])
    except (OSError, IndexError, ValueError):
        return 0.0


def wait_for_resources(poll=10):
    """Block while the machine is short of memory or its CPUs are contended."""
    time.sleep(random.uniform(0, 3))                          # workers should not all start in the same instant
    while avail_gb() < MIN_AVAIL_GB or cpu_pressure() > MAX_PRESSURE:
        time.sleep(poll + random.uniform(0, poll))


def docker_run(image, argv, *, mounts=(), env=None, memory="2g", timeout=600, network=False, workdir=None,
               tsan=False, stdin_text=None, pids=512, big_stack=False, perf=False):
    """Run argv in a fresh container as the host user. Returns (exit code, output, seconds).

    mounts: (host path, container path, "ro" or "rw"). Exit code 124 means the time limit was hit.
    tsan=True adds what ThreadSanitizer needs on this kernel (the caller still prefixes `setarch -R`).
    perf=True gives access to performance counters, which `rr` needs. On a host with a strict
    perf_event_paranoid setting that is only possible as root inside the container, with two extra
    capabilities; files written to read-write mounts are handed back to the host user at the end.
    """
    name = f"fp-{uuid.uuid4().hex[:12]}"
    cmd = ["docker", "run", "--rm", "-i", "--name", name,
           f"--memory={memory}", "--memory-swap", memory, "--cpu-shares", "128", f"--pids-limit={pids}",
           "-e", "HOME=/tmp"]
    if perf:
        cmd += ["--cap-add", "PERFMON", "--cap-add", "SYS_PTRACE"]
    else:
        cmd += ["-u", f"{os.getuid()}:{os.getgid()}"]
    if tsan:
        cmd += ["--security-opt", "seccomp=unconfined"]
    if big_stack:                                   # Goblint recurses deeply on large programs
        cmd += ["--ulimit", "stack=1073741824:1073741824"]
    if not network:
        cmd += ["--network", "none"]
    for host, cont, mode in mounts:
        cmd += ["-v", f"{pathlib.Path(host).resolve()}:{cont}:{mode}"]
    for k, v in (env or {}).items():
        cmd += ["-e", f"{k}={v}"]
    if workdir:
        cmd += ["-w", workdir]
    if perf:
        rw = " ".join(cont for _, cont, mode in mounts if mode == "rw")
        wrapper = (f'timeout --kill-after=10 {int(timeout)} "$@"; rc=$?; '
                   f'chown -R {os.getuid()}:{os.getgid()} {rw} 2>/dev/null; exit $rc')
        cmd += ["--entrypoint", "bash", image, "-c", wrapper, "run"] + [str(a) for a in argv]
    else:
        cmd += ["--entrypoint", "timeout", image, "--kill-after=10", str(int(timeout))] + [str(a) for a in argv]
    t0 = time.time()
    try:
        p = subprocess.run(cmd, input=stdin_text, capture_output=True, text=True, errors="replace",
                           timeout=timeout + 60)
        rc, out = p.returncode, p.stdout + p.stderr
    except subprocess.TimeoutExpired as e:
        rc, out = 124, (e.stdout or b"").decode(errors="replace") if isinstance(e.stdout, bytes) else (e.stdout or "")
    finally:
        subprocess.run(["docker", "rm", "-f", name], capture_output=True)
    return rc, out, round(time.time() - t0, 1)


def remove_tree(path):
    """Delete a directory, also when a container left root-owned files in it."""
    path = pathlib.Path(path)
    try:
        shutil.rmtree(path)
    except PermissionError:
        subprocess.run(["docker", "run", "--rm", "-v", f"{path.parent.resolve()}:/p", BUILD_IMAGE, "rm", "-rf",
                        f"/p/{path.name}"], capture_output=True)


def pmap(fn, items, jobs, guard=True):
    """Run fn over items with `jobs` workers, in a fixed order of submission; results keep the input order."""
    def wrapped(x):
        if guard:
            wait_for_resources()
        return fn(x)
    with cf.ThreadPoolExecutor(jobs) as ex:
        return list(ex.map(wrapped, items))
