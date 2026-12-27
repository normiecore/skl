#!/usr/bin/env python3
"""Where this game stands on the way from idea to public beta, and what comes next.

    python3 tools/path.py                        the stage it is at, what is open, and docs/NOW.md
    python3 tools/path.py all                    every stage, with the proof of each gate
    python3 tools/path.py done GATE "proof"      closes a gate. The proof is a picture, a number, a build or somebody's words
    python3 tools/path.py skip GATE "reason"     says why a gate doesn't fit this game
    python3 tools/path.py open GATE "reason"     opens it again, because something turned out otherwise
    python3 tools/path.py decide                 adds a decision to docs/DECISIONS.md, from lines such as "Question: ..." on standard input

What each gate means and how to get there: docs/kit/1-path.md. The answers are kept in docs/path-log.json.
"""
import datetime
import json
import sys
from pathlib import Path

DOCS = Path(__file__).resolve().parent.parent / "docs"
LOG = DOCS / "path-log.json"
PARTS = ["Question", "Options", "How", "Chosen", "Turned down", "Because", "Limits", "Open again if", "Whose"]
NEEDED = ["Question", "Chosen", "Because", "Whose"]
EMPTY = {"done", "yes", "ok", "finished", "works", "complete", "completed", "tested", "n/a", "todo"}


def stages():
    return json.loads((DOCS / "path.json").read_text(encoding="utf-8"))


def log():
    return json.loads(LOG.read_text(encoding="utf-8")) if LOG.exists() else {}


def today():
    return datetime.date.today().isoformat()


def show(everything):
    said, here = log(), None
    closed = lambda gate: said.get(gate, {}).get("is") in ("done", "skipped")
    for stage in stages():
        left = [g for g in stage["gates"] if not closed(g)]
        if left and here is None:
            here = stage["stage"]
        # Stage 1 waits for Apple and the owner, so it runs beside the others and stays in sight until it is through.
        in_sight = everything or stage["stage"] == here or left and here is not None and stage["stage"] == 1
        mark = "✓" if not left else "●" if in_sight and not everything or stage["stage"] == here else "○"
        print(f"{mark} {stage['stage']}  {stage['name']:<18} {stage['asks']}" + (f"  ({len(left)} open)" if left else ""))
        if in_sight:
            for gate, what in stage["gates"].items():
                about = said.get(gate, {})
                print(f"     {'✓' if closed(gate) else '○'} {gate}: {what}")
                if about:
                    print(f"         {about['is']} {about['day']}: {about['why']}")
    print("\nEvery gate is closed." if here is None else f"\nHow to get through stage {here}: docs/kit/1-path.md. Close a gate with: python3 tools/path.py done GATE \"proof\"")
    if not everything:
        print("\n" + "-" * 60 + "\n" + (DOCS / "NOW.md").read_text(encoding="utf-8").strip())


def mark(how, gate, why):
    known = [g for stage in stages() for g in stage["gates"]]
    if gate not in known:
        raise SystemExit(f"There is no gate called {gate}. There are: " + ", ".join(known))
    if len(why.split()) < 3 or why.strip(" .!").lower() in EMPTY:
        raise SystemExit("Say how you know, or why: a build number, a measured number, what somebody said, where the picture is.")
    said = log()
    said[gate] = {"is": how, "day": today(), "why": why.strip()}
    LOG.write_text(json.dumps(said, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"{gate} is {how}")


def decide(text):
    found, part = {}, None
    for line in text.splitlines():
        name, colon, rest = line.partition(":")
        if colon and name.strip() in PARTS:
            part = name.strip()
            found[part] = rest.strip()
        elif part and line.strip():
            found[part] += "\n  " + line.strip()
    missing = [p for p in NEEDED if not found.get(p)]
    if missing:
        raise SystemExit("Still needed: " + ", ".join(missing) + ". The lines are:\n" + "\n".join(f"  {p}: ..." for p in PARTS)
                         + "\nWhose is \"the owner's\" or \"the AI's call, open to change\". What each is for: docs/kit/2-deciding.md")
    entry = f"\n### {found['Question'].splitlines()[0]}\n\n*{today()}*\n\n" + "".join(f"- **{p}:** {found[p]}\n" for p in PARTS[1:] if found.get(p))
    with open(DOCS / "DECISIONS.md", "a", encoding="utf-8") as file:
        file.write(entry)
    print("Added to docs/DECISIONS.md. If it makes a rule, put the rule in docs/DESIGN.md or docs/PROMISES.md as well.")


def main(words):
    marks = {"done": "done", "skip": "skipped", "open": "open again"}
    if not words or words == ["all"]:
        show(bool(words))
    elif words == ["decide"]:
        decide("" if sys.stdin.isatty() else sys.stdin.read())
    elif words[0] in marks and len(words) == 3:
        mark(marks[words[0]], words[1], words[2])
    else:
        raise SystemExit(__doc__)


if __name__ == "__main__":
    main(sys.argv[1:])
