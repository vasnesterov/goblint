#!/usr/bin/env python3
"""The two commands given to the trigger agent in its working directory.

  ./sbx '<shell command>'   run a command in the test sandbox, with the working directory mounted at /work
  ./check                   run ./test.sh several times under ThreadSanitizer and say whether it hits the target

Called as: sandbox_tool.py sbx|check <item dir> <session dir> [command]
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent.parent
sys.path.insert(0, str(ROOT / "lib"))
import trigger  # noqa: E402
import tsan  # noqa: E402
from common import docker_run, read_json  # noqa: E402

SBX_SECONDS = 300
CHECK_RUNS = 5


def sbx(item, session, command, image):
    mounts = [(item["tsan_dir"], "/bin/t", "ro"), (item["src"], item["mount"], "ro"), (session, "/work", "rw")]
    env = {"BIN": f"/bin/t/{item['binary']}"}
    if item.get("plain_dir"):
        mounts.append((item["plain_dir"], "/bin/p", "ro"))
        env["PLAIN"] = f"/bin/p/{item['binary']}"
    rc, out, secs = docker_run(image, ["bash", "-c", command], mounts=mounts, env=env, memory="2g",
                               timeout=SBX_SECONDS, tsan=True, workdir="/work", perf=True)
    if len(out) > 12000:
        out = out[:6000] + "\n... (output cut) ...\n" + out[-6000:]
    return f"{out}\n[exit code {rc}, {secs:.0f} s]"


def check(item, session, image):
    target = read_json(session / "target.json")
    script = session / "test.sh"
    if not script.exists():
        return "ERROR: ./test.sh does not exist"
    n = len(list((session / "checks").glob("*"))) if (session / "checks").exists() else 0
    res = trigger.check(item, target, script.read_text(), session / "checks" / f"{n:03d}", runs=CHECK_RUNS, image=image)
    lines = [f"{res['hits']} of {res['runs']} runs hit the target.", f"exit codes: {' '.join(res['exit_codes'])}"]
    for key, k in sorted(res["races"].items(), key=lambda kv: -kv[1]):
        mark = "  <-- on the target" if key in res["hit_races"] else ""
        lines.append(f"  race seen in {k} runs: {key}{mark}")
    if not res["races"]:
        lines.append("  ThreadSanitizer reported no race in the program's own code.")
        last = session / "checks" / f"{n:03d}" / f"run{CHECK_RUNS}"
        for name in ("stdout", "stderr"):
            if (last / name).exists():
                lines.append(f"  last run {name}: {(last / name).read_text(errors='replace')[-500:]!r}")
    return "\n".join(lines)


if __name__ == "__main__":
    mode, item_dir, session = sys.argv[1], pathlib.Path(sys.argv[2]), pathlib.Path(sys.argv[3])
    item = tsan.load_item(item_dir)
    image = trigger.sandbox_image()
    print(sbx(item, session, sys.argv[4], image) if mode == "sbx" else check(item, session, image))
