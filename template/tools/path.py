#!/usr/bin/env python3
"""Where this game stands on the way from idea to public beta, and what comes next.

    python3 tools/path.py                        the stage it is at, what is open, and docs/NOW.md
    python3 tools/path.py all                    every stage, with the proof of each gate
    python3 tools/path.py done GATE "proof"      closes a gate. The proof is a picture, a number, a build or somebody's words
    python3 tools/path.py skip GATE "reason"     says why a gate doesn't fit this game
    python3 tools/path.py open GATE "reason"     opens it again, because something turned out otherwise
    python3 tools/path.py decide                 adds a decision to docs/DECISIONS.md, from lines such as "Question: ..." on standard input

And the problems every game meets, each to be found out as early as it can be:

    python3 tools/path.py problems                    the list, with what we know of each
    python3 tools/path.py plan PROBLEM "the test"     the smallest test that would tell
    python3 tools/path.py settle PROBLEM "answer"     what we found, and what follows
    python3 tools/path.py skip PROBLEM "reason"       it doesn't apply to this game
    python3 tools/path.py open PROBLEM "reason"       it is back
    python3 tools/path.py add NAME STAGE "problem"    one of this game's own, and the stage it should be settled by

The problems are explained in docs/kit/0-problems.md. What each gate means and how to get there: docs/kit/1-path.md. The answers are kept in docs/path-log.json.
"""
import datetime
import json
import re
import sys
from pathlib import Path

DOCS = Path(__file__).resolve().parent.parent / "docs"
LOG = DOCS / "path-log.json"
PROBLEMS = DOCS / "problems.json"
PARTS = ["Question", "Options", "How", "Chosen", "Turned down", "Because", "Limits", "Open again if", "Whose"]
NEEDED = ["Question", "Chosen", "Because", "Whose"]
CLOSED = ("done", "skipped")
EMPTY = {"done", "yes", "ok", "finished", "works", "complete", "completed", "tested", "n/a", "todo"}


def stages():
    return json.loads((DOCS / "path.json").read_text(encoding="utf-8"))


def log():
    return json.loads(LOG.read_text(encoding="utf-8")) if LOG.exists() else {}


def problems():
    return json.loads(PROBLEMS.read_text(encoding="utf-8"))


def at():
    """The first stage with an open gate."""
    said = log()
    return next((s["stage"] for s in stages() if any(said.get(g, {}).get("is") not in CLOSED for g in s["gates"])), 9)


def today():
    return datetime.date.today().isoformat()


def show(everything):
    said, here = log(), None
    closed = lambda gate: said.get(gate, {}).get("is") in CLOSED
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
    late = [p["id"] for p in problems() if p["due"] <= at() and said.get(p["id"], {}).get("is") not in ("settled", "skipped")]
    if late:
        print("\nProblems to settle by now: " + ", ".join(late) + ". See: python3 tools/path.py problems")
    if not everything:
        print("\n" + "-" * 60 + "\n" + (DOCS / "NOW.md").read_text(encoding="utf-8").strip())


def show_problems():
    said, here = log(), at()
    for p in sorted(problems(), key=lambda p: p["due"]):
        about = said.get(p["id"], {})
        over = about.get("is") in ("settled", "skipped")
        print(f"{'✓' if over else '●' if p['due'] <= here else '○'} {p['id']:<14} {p['problem']}  (by stage {p['due']})")
        if about:
            print(f"                 {about['is']} {about['day']}: {about['why']}")
    print("\n● is due now. Take the one that would be worst and that you are least sure of first. Ways to find out: docs/kit/0-problems.md")


def add(name, due, problem):
    everything = problems()
    if name in {p["id"] for p in everything} | {g for s in stages() for g in s["gates"]} or not re.fullmatch(r"[a-z][a-z0-9-]*", name):
        raise SystemExit("The name is short, in small letters, and not used yet.")
    if due not in list("012345678"):
        raise SystemExit("The stage is a number from 0 to 8: the latest one by which it should be settled.")
    everything.append({"id": name, "due": int(due), "problem": problem.strip()})
    PROBLEMS.write_text("[\n" + ",\n".join(" " + json.dumps(p, ensure_ascii=False) for p in everything) + "\n]\n", encoding="utf-8")
    print(f"{name} is on the list. Next: python3 tools/path.py plan {name} \"the smallest test that would tell\"")


def mark(how, gate, why):
    known = [g for stage in stages() for g in stage["gates"]]
    asked = [p["id"] for p in problems()]
    if how in ("planned", "settled") and gate not in asked:
        raise SystemExit(f"There is no problem called {gate}. There are: " + ", ".join(asked))
    if how == "done" and gate not in known or gate not in known + asked:
        raise SystemExit(f"There is no gate called {gate}. There are: " + ", ".join(known))
    if len(why.split()) < 3 or why.strip(" .!").lower() in EMPTY:
        raise SystemExit("Say how you know, or why: a build number, a measured number, what somebody said, where the picture is.")
    said = log()
    unsorted = [p for p in asked if p not in said]
    if gate == "problems-sorted" and how == "done" and unsorted:
        raise SystemExit("These have no test, answer or reason yet: " + ", ".join(unsorted))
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
    marks = {"done": "done", "skip": "skipped", "open": "open again", "plan": "planned", "settle": "settled"}
    if not words or words == ["all"]:
        show(bool(words))
    elif words == ["problems"]:
        show_problems()
    elif words[0] == "add" and len(words) == 4:
        add(*words[1:])
    elif words == ["decide"]:
        decide("" if sys.stdin.isatty() else sys.stdin.read())
    elif words[0] in marks and len(words) == 3:
        mark(marks[words[0]], words[1], words[2])
    else:
        raise SystemExit(__doc__)


if __name__ == "__main__":
    main(sys.argv[1:])
