#!/usr/bin/env python3
"""Checks the kit itself: links, stages, private things, and that KIT-IN-ONE-FILE.md is up to date.

    python3 tools/check_kit.py            says what is wrong
    python3 tools/check_kit.py --write    makes KIT-IN-ONE-FILE.md again first
"""
import json
import re
import subprocess
import sys
from pathlib import Path

KIT = Path(__file__).resolve().parent.parent
ONE = KIT / "KIT-IN-ONE-FILE.md"
PARTS = ["AGENTS.md"] + [f"guide/{n}" for n in ("0-problems.md", "1-path.md", "2-deciding.md", "3-engineering.md", "4-shipping.md", "5-working.md", "6-lessons.md", "7-lasting.md", "8-design.md")]
LINK = re.compile(r"(?<!!)\[([^\]]+)\]\(([^)\s]+)\)")
# Shapes of private things. Names can't be known here, because writing them down would give them away.
PRIVATE = {
    "an email address": r"[\w.+-]+@(?!users\.noreply\.github\.com|anthropic\.com|example\.)[\w-]+\.[a-z]{2,}",
    "a key": r"-----BEGIN [A-Z ]*PRIVATE KEY|gh[pousr]_\w{20}|github_pat_\w{20}|sk-[\w-]{20}|AKIA[0-9A-Z]{16}",
    "a link to a private chat or page": r"claude\.ai/(code/session|chat|artifact|share)/\w|chatgpt\.com/(c|share)/\w|grok\.com/(chat|share)/\w",
    "a tester invitation": r"testflight\.apple\.com/join/\w",
    "a phone number": r"\+\d{1,3}[ -]?\d{2,4}[ -]\d{3}[ -]?\d{3,4}\b",
}


def anchor(heading):
    """GitHub's name for a heading."""
    plain = LINK.sub(r"\1", heading).replace("`", "").replace("*", "").strip().lower()
    return re.sub(r"[^\w\- ]", "", plain).replace(" ", "-")


def anchors(text):
    return {anchor(h) for h in re.findall(r"^#+ (.+)$", re.sub(r"^```.*?^```", "", text, flags=re.S | re.M), re.M)}


def one_file():
    """The rules and the guide one after another. A link between them leads to the place further down."""
    first = {part: anchor(re.search(r"^# (.+)$", (KIT / part).read_text(encoding="utf-8"), re.M)[1]) for part in PARTS}
    whole = ["<!-- Made by tools/check_kit.py. Change the files it is made from, not this one. -->\n\n"
             "This is the whole starter kit in one file, for an AI that can't open the repository. "
             "The template and the tools are at https://github.com/normiecore/skl.\n"]
    for part in PARTS:
        def lead(found, here=part):
            words, to = found[1], found[2]
            if re.match(r"https?:|mailto:|#", to):
                return found[0]
            path, _, place = to.partition("#")
            file = ((KIT / here).parent / path).resolve().relative_to(KIT).as_posix()
            return f"[{words}](#{place or first[file]})" if file in first else f"{words} (`{file}`)"
        whole.append(LINK.sub(lead, (KIT / part).read_text(encoding="utf-8")).strip() + "\n")
    return "\n---\n\n".join(whole)


def wrong():
    files = subprocess.run(["git", "-C", str(KIT), "ls-files", "-co", "--exclude-standard"], capture_output=True, text=True, check=True).stdout.split("\n")
    texts = {}
    for name in filter(None, files):
        try:
            texts[name] = (KIT / name).read_text(encoding="utf-8")
        except (UnicodeDecodeError, FileNotFoundError):
            continue
    for name, text in texts.items():
        for what, shape in PRIVATE.items():
            for found in re.finditer(shape, text):
                if name != "tools/check_kit.py":
                    yield f"{name}:{text.count(chr(10), 0, found.start()) + 1} looks like {what}"
        if not name.endswith(".md") or name == ONE.name:
            continue
        for _, to in LINK.findall(text):
            if re.match(r"https?:|mailto:", to):
                continue
            path, _, place = to.partition("#")
            file = (KIT / name).parent / path if path else KIT / name
            if not file.exists():
                yield f"{name} links to {to}, which isn't there"
            elif place and place not in anchors(file.read_text(encoding="utf-8")):
                yield f"{name} links to {to}, and there is no such heading"
    if anchors_twice := [a for a in anchors(one_file()) if sum(anchor(h) == a for h in re.findall(r"^#+ (.+)$", one_file(), re.M)) > 1]:
        yield f"{ONE.name}: two headings are called {', '.join(anchors_twice)}, so links to the second go astray"

    path = (KIT / "guide/1-path.md").read_text(encoding="utf-8")
    known = [g for stage in json.loads((KIT / "template/docs/path.json").read_text(encoding="utf-8")) for g in stage["gates"]]
    for gate in known:
        if f"`{gate}`" not in path:
            yield f"guide/1-path.md doesn't explain the gate {gate}"
    told = (KIT / "guide/0-problems.md").read_text(encoding="utf-8")
    listed = {(p["id"], p["problem"]) for p in json.loads((KIT / "template/docs/problems.json").read_text(encoding="utf-8"))}
    if listed != set(re.findall(r"^### `([\w-]+)` (.+)$", told, re.M)):
        yield "guide/0-problems.md and template/docs/problems.json don't list the same problems"
    for tool in set(re.findall(r"(?:python3 )?((?:tools|scripts)/[\w-]+\.(?:py|sh))", "\n".join(t for n, t in texts.items() if n.endswith(".md")))):
        if not any((KIT / where / tool).exists() for where in ("", "template")):
            yield f"the guide speaks of {tool}, which isn't there"
    if not ONE.exists() or ONE.read_text(encoding="utf-8") != one_file():
        yield f"{ONE.name} is behind. Run: python3 tools/check_kit.py --write"


if __name__ == "__main__":
    if "--write" in sys.argv:
        ONE.write_text(one_file(), encoding="utf-8")
    found = list(wrong())
    print("\n".join(found) or "The kit is in order.")
    sys.exit(bool(found))
