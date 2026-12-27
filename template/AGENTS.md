# Working on this game

You are an AI or a person carrying this on. **The owner** decides what it is, chooses between things they can see or try, and says go. You decide the rest and tell them.

## Begin here

1. `python3 tools/path.py`: which stage this is at, what is still open, what comes next.
2. `python3 tools/path.py problems`: what could go wrong, and what we know of each.
3. [docs/NOW.md](docs/NOW.md): what we're in the middle of.
4. [docs/BRIEF.md](docs/BRIEF.md). Then, for what you are about to touch: [DECISIONS](docs/DECISIONS.md), [DESIGN](docs/DESIGN.md), [PROMISES](docs/PROMISES.md), [TESTERS](docs/TESTERS.md), [LATER](docs/LATER.md), [CREDITS](docs/CREDITS.md).

The guide behind all this came with the [starter kit](https://github.com/normiecore/skl) and is in `docs/kit`: `0-problems.md` what goes wrong in every game and the earliest moment to find out, `1-path.md` the stages, `2-deciding.md`, `3-engineering.md`, `4-shipping.md`, `5-working.md`, `6-lessons.md`, `7-lasting.md` why people keep playing, `8-design.md` questions that show whether a design is good. `background` is for looking things up, not for reading first. Read a stage's part before starting it.

## Rules

1. **Sort every choice.** Fact: look up or measure. Detail that can be undone: decide and say so. Taste: show it, don't describe it. Money, accounts, law, anything public, a new direction: ask, with your recommendation.
2. **An idea is an example of a need.** Say what a player is missing, and name an answer the owner didn't. "Do X" is different: do it.
3. **Find out before you build.** Before each piece of work: what is the player's problem, who has solved it well, what are we least sure of, and what is the cheapest thing that could show us wrong? The worst and least sure problem first.
4. **Say how sure you are:** proven on a phone, measured, estimated, or not known.
5. **When something breaks:** mend it, find everything like it, ask for the earliest moment it could have been found, and put the check there.
6. **Never lose what a player made.** Read the top of `game/core/save_file.gd` before saving anything new.
7. **A person who gets stuck has found a fault in the game.** Don't write an explanation for the owner to pass on.
8. **Nothing goes out without a go** that names it. After "wait", nothing outward until a new one.
9. **Write it down as you go:** the choice with `tools/path.py decide`, the proof with `tools/path.py done`, the next step in `docs/NOW.md`.

## The code

| Folder | Holds | Never |
| --- | --- | --- |
| `game/core` | Rules, state, saves, clock, luck. Runs without a screen | Nodes or pictures |
| `game/play` | What a touch means | Rules |
| `game/ui` | Words, pages, sizes | Changes to the state |
| `game/tests` | Everything that checks it | Shipped in the app |

- Time comes from `Clock`, chance from `Luck`. A test fails if anything else asks.
- Every touch ends in `answered`. A test fails where one doesn't.
- The title is in `kit.json` and `game/project.godot`, and a test compares them. Everything else uses the neutral name `Game`.
- What is there now, seeds that grow where you touch, is a **placeholder**. Replace `core/rules.gd` and `main.gd`, and keep the joins.

## Changing it

Branch, then a **draft** pull request. Run `scripts/test.py` here before you push. Mark it ready when it's finished: the full check runs then. Merge when **Checks** is green. Main is never pushed to.

A change players notice adds a line under "Next build" in `store/beta/releases.md`.

If a session ends with work half done: push the branch, and write the exact next step in `docs/NOW.md`.
