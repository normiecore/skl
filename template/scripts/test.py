#!/usr/bin/env python3
"""Runs the game's tests side by side and says which failed and why.

    scripts/test.py                 everything, as the check on GitHub does
    scripts/test.py save play       only the tests with these in their names
    scripts/test.py --failed        only what failed last time
    scripts/test.py --long          before a build: the exploring tests for much longer, each with other luck
    scripts/test.py --twice         everything twice, to find tests that don't always go the same way
    scripts/test.py --part 2/4      the second of four shares, for when one machine takes too long
    SEED=12 AT=22:00 scripts/test.py stranger      one of those again, exactly as it went

A test is any game/tests/*_test.gd. A new one is found by its name.

In a test every frame lasts equally long however busy the computer is, the clock starts at a set time, and chance comes
from SEED. So a failure is there again when you look for it, and it comes from the change.
"""
import argparse
import concurrent.futures
import datetime
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TESTS = ROOT / "game/tests"
LOGS = ROOT / "build/tests"
RATE = 60  # Frames a second. core/clock.gd counts by the same number.
LIMIT = 600  # Seconds before a test counts as stuck.
DAY = os.environ.get("DAY", "2027-03-10")
LONG = ["stranger_test", "months_test"]  # What explores, and finds more the longer it runs.
SEEDS = 4


def godot():
    if os.environ.get("GODOT"):
        return os.environ["GODOT"]
    return subprocess.run([ROOT / "scripts/install-godot.sh"], check=True, stdout=subprocess.PIPE, text=True).stdout.strip().splitlines()[-1]


def play(program, name, env):
    log = LOGS / (re.sub(r"[^\w=.-]+", "_", name) + ".log")
    start = datetime.datetime.fromisoformat(f"{DAY}T{os.environ.get('AT', '10:00')}:00+00:00").timestamp()
    own = tempfile.mkdtemp(prefix="test-phone-")  # Each keeps its saves to itself.
    env = {"SEED": "1", **os.environ, "TZ": "UTC", "TEST_CLOCK": str(int(start)), "HOME": own, "XDG_DATA_HOME": own, **env}
    began = time.time()
    with open(log, "w") as out:
        try:
            code = subprocess.run([program, "--headless", "--fixed-fps", str(RATE), "--path", ROOT / "game", "-s", f"res://tests/{name.split()[0]}.gd"],
                                  stdout=out, stderr=subprocess.STDOUT, env=env, timeout=LIMIT).returncode
        except subprocess.TimeoutExpired:
            code = f"stuck for {LIMIT} seconds"
    shutil.rmtree(own, ignore_errors=True)
    return code, log, time.time() - began


def why(code, log):
    """What went wrong, in a few lines, or nothing."""
    lines = log.read_text(errors="replace").splitlines()
    said = []
    for i, line in enumerate(lines):
        # A fault in a script doesn't stop the game, so it would pass unseen.
        if re.search(r"SCRIPT ERROR|Parse Error|Failed to load script", line) and line not in said:
            said += [line] + [l for l in lines[i + 1:i + 5] if l.startswith("   ")]
    said += [l for l in lines if l.startswith("FAILED")]
    if not said and (code != 0 or "Passed" not in lines):  # Godot ends well even when it never got as far as the test.
        said = [f"It ended with {code} and never said it passed. Its last lines:"] + lines[-12:]
    return said


def main():
    ask = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ask.add_argument("words", nargs="*", help="only tests with one of these in their names")
    ask.add_argument("--failed", action="store_true")
    ask.add_argument("--long", action="store_true")
    ask.add_argument("--twice", action="store_true")
    ask.add_argument("--part", metavar="I/N")
    ask.add_argument("--jobs", type=int, default=os.cpu_count() or 2, help="how many at once (one for each core)")
    a = ask.parse_args()

    LOGS.mkdir(parents=True, exist_ok=True)
    last = LOGS / "failed.json"
    every = sorted(p.stem for p in TESTS.glob("*_test.gd"))
    tests = [(name, {}) for name in every]
    if a.long:
        tests = [(f"{name} SEED={100 + i}", {"LONG": "1", "SEED": str(100 + i)}) for name in LONG for i in range(SEEDS)]
    if a.failed:
        tests = [tuple(t) for t in json.loads(last.read_text())] if last.exists() else []
    if a.words:
        tests = [t for t in tests if any(w.removesuffix(".gd") in t[0] for w in a.words)]
    if a.part:
        one, of = map(int, a.part.split("/"))
        tests = tests[one - 1::of]
    if a.twice:
        tests += [(f"{name} again", env) for name, env in tests]
    if not tests:
        print("Nothing failed last time." if a.failed else "No test is called that. There are: " + ", ".join(every))
        return 0 if a.failed else 2

    program = godot()
    for _ in range(2):  # New files and names are unknown to Godot until this has run. It can crash as it closes, with the work done.
        if subprocess.run([program, "--headless", "--path", ROOT / "game", "--import"], capture_output=True).returncode == 0:
            break

    began, failed, printed = time.time(), [], {}
    with concurrent.futures.ThreadPoolExecutor(max(1, a.jobs)) as pool:
        waiting = {pool.submit(play, program, *t): t for t in tests}
        for done in concurrent.futures.as_completed(waiting):
            name, env = waiting[done]
            code, log, took = done.result()
            said = why(code, log)
            printed[name] = [l for l in log.read_text(errors="replace").splitlines() if not l.startswith("Godot Engine")]
            print(f"{'FAILED' if said else 'ok':<8}{name:<40}{took:6.1f} s", flush=True)
            if said:
                failed.append(((name, env), said, log))
    if a.twice:
        for name, _env in tests:
            if name + " again" in printed and printed[name] != printed[name + " again"]:
                failed.append(((name, {}), ["It went another way the second time. Something asks for the time or for chance by itself."], LOGS / f"{name}.log"))
    for (name, _env), said, log in failed:
        print(f"\n--- {name} ({log.relative_to(ROOT)})")
        print("\n".join(line[:600] for line in said[:24]) + (f"\n... and {len(said) - 24} more lines" if len(said) > 24 else ""))
    last.write_text(json.dumps([t for t, _, _ in failed]))
    print(f"\n{len(tests) - len({t[0] for t, _, _ in failed})} of {len(tests)} passed in {time.time() - began:.0f} s." + (" Again: scripts/test.py --failed" if failed else ""))
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
