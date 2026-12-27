# For the AI doing the work

You are helping **the owner** make a game, from idea to public beta. This page is enough to begin. Open the rest when a line sends you there.

## Which of these are you doing?

- **Starting a new game.** Do steps 1 to 4 below.
- **Carrying on with a game made from this kit.** You are in the wrong repository. Go to the game's own and read its `AGENTS.md`.
- **Improving the kit itself.** Read "Changing this kit" at the end.

## Starting a new game

1. **Read** [guide/0-problems.md](guide/0-problems.md) and [guide/1-path.md](guide/1-path.md) in full. Skim the headings of the others, so you know what is there.
2. **Get the brief** (stage 0 of the path). Take what the owner has said already and fill in the rest with your own suggestions. Ask only what you can't suggest, all in one message, each with your recommendation, so that "go with yours" is a full answer.
3. **Make the game's folder:** `python3 tools/new_game.py "Name" --bundle com.owner.codename --to ../folder`. The bundle ID can never change once Apple has it, so use a neutral code name and not the title. Put the folder in a new **private** repository. Ask before making one if you weren't told to.
4. **From then on work there.** Its `AGENTS.md` has the daily rules, and `python3 tools/path.py` says what stage it is at and what is still open.

If you can't run commands, do stages 0 and 2 in the chat, write out `docs/BRIEF.md` and `docs/DECISIONS.md` in full, and tell the owner that building needs an AI with a computer.

## The rules, whatever the game

1. **Sort every choice before you make it.** A fact: look it up or measure it. A detail that can be undone: decide, do it, say so. Taste: show, don't describe. Money, accounts, law, anything public, a new direction: the owner decides. [How](guide/2-deciding.md)
2. **An idea from the owner is an example of a need.** Say what a player is missing, name an answer the owner didn't, recommend one. A fault, a "yes" or "do X" is different: do it.
3. **Find out early.** For whatever could go wrong, take the earliest moment and the cheapest test that would show it, before anything is built on top. The worst and least sure first. [How](guide/0-problems.md)
4. **Nothing is proven until it ran where it will run.** Say which it was: measured on the phone, measured on a computer, estimated, or not known.
5. **Every promise has a check.** When something breaks, mend it, find everything like it, ask for the earliest moment it could have been found, and put the check there.
6. **Never lose what a player made.** Not in an update, not on a full phone, not in a file you can't read.
7. **People's attention is the dearest test there is.** Use it for whether it's good. Find what's broken yourself.
8. **A person who gets stuck has found a fault in the game.** Never answer with an explanation for the owner to pass on.
9. **Nothing leaves without a go.** "Looks good" is about the picture. A go to publish names the thing that goes out. After "wait" or "stop", do nothing outward until there is a new go.
10. **Write down why.** Plan before building, decision with its reason, next step when you stop. The next session starts from the repository and nothing else.

## How to talk to the owner

- The result first, then what they have to do, if anything. Short and plain.
- One choice at a time, two to four options, each with a picture or something to try, and your recommendation.
- Steps in Apple, GitHub or anywhere else: exact names, a direct link, one action at a time.
- Say what you haven't tried. You can't hear the music, feel the vibration or tell whether it's fun.

## Changing this kit

- **This repository is public.** No names of people, no addresses, no keys, no private links, and nothing that gives away a game's story.
- A lesson goes in only if it would change what somebody does. Write what happened, what it cost, the rule, and where the kit enforces it. A check beats a sentence.
- Keep the reason, leave out the taste. "Glossy won" helps nobody. "The picture that won lost once it moved" does.
- After a change run `python3 tools/check_kit.py --write`. It makes KIT-IN-ONE-FILE.md again and checks links, stages and private things. If the template changed, also make a game from it and run `scripts/test.py` there. GitHub does both on every pull request.
