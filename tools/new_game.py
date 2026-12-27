#!/usr/bin/env python3
"""Makes the folder of a new game from the template: a tiny game that runs, is tested, and has its way to TestFlight.

    python3 tools/new_game.py "Name of the game" --bundle com.yourname.codename --to ../folder

The bundle ID can never change once Apple has it, so use a code name and not the title. The title can change at any time.
"""
import argparse
import re
import shutil
import subprocess
import sys
from pathlib import Path

KIT = Path(__file__).resolve().parent.parent
LEAVE = shutil.ignore_patterns(".godot", "build", "build.txt", "__pycache__", "*.uid", "*.import")
NAMED = ["kit.json", "README.md", "game/project.godot", "game/export_presets.cfg"]


def main():
    ask = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ask.add_argument("name")
    ask.add_argument("--bundle", required=True)
    ask.add_argument("--to", required=True, type=Path)
    a = ask.parse_args()
    if not re.fullmatch(r"[a-z][a-z0-9]*(\.[a-z0-9]+(-[a-z0-9]+)*){2,}", a.bundle):
        ask.error("the bundle ID is small letters, digits and dots, such as com.yourname.codename")
    if not a.name.strip() or re.search(r'["\\\n<>&]', a.name) or len(a.name) > 30:
        ask.error("the name has 1 to 30 letters, which is Apple's limit, and none of \" \\ < > &")
    if a.to.exists() and any(p.name != ".git" for p in a.to.iterdir()):
        ask.error(f"{a.to} is not empty, and nothing in it is touched")

    shutil.copytree(KIT / "template", a.to, ignore=LEAVE, dirs_exist_ok=True)
    shutil.copytree(KIT / "guide", a.to / "docs/kit")
    for name in NAMED:
        file = a.to / name
        text = file.read_text(encoding="utf-8")
        file.write_text(text.replace("New Game", a.name.strip()).replace("com.example.newgame", a.bundle), encoding="utf-8")
    if not (a.to / ".git").exists() and shutil.which("git"):
        subprocess.run(["git", "init", "--quiet", "--initial-branch=main", str(a.to)], check=True)
    print(f"{a.name.strip()} is in {a.to}\n\nNext, in that folder:\n  python3 tools/path.py     what comes first\n  scripts/test.py           whether everything works here (fetches Godot the first time, 1.3 GB)")


if __name__ == "__main__":
    sys.exit(main())
