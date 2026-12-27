# A starter kit for games

From an idea to a public beta by the same steps each time, for any kind of game and with any AI doing the building.

It was made from what went right and wrong in one real iPhone game: about five days from the first message to Apple's review of the open beta, a little over 400 changes and 1,900 test runs. The kit keeps **how things were decided and why**, and the parts that worked. It leaves out what that game happened to choose.

It starts from **problems, not techniques.** Most lost time came from finding something out late that could have been found out early and cheaply. So the kit moves the finding out to the front, and leaves you free in how to answer.

## What is in it

| | |
| --- | --- |
| [AGENTS.md](AGENTS.md) | Where an AI starts. The rules on one page |
| [guide/0-problems.md](guide/0-problems.md) | **The middle of it.** The problems every game meets, the earliest moment each can be found out, and several ways to answer it |
| [guide/1-path.md](guide/1-path.md) | Nine stages, from idea to public beta. Each says what to do, who decides, and what must be true before going on |
| [guide/2-deciding.md](guide/2-deciding.md) | How to choose: who decides what, how to settle taste before it is expensive, how to say how sure you are |
| [guide/3-engineering.md](guide/3-engineering.md) | The game as a system: promises and what proves them, budgets, saves, tests |
| [guide/4-shipping.md](guide/4-shipping.md) | Apple, TestFlight and the public beta, in the order that avoids waiting |
| [guide/5-working.md](guide/5-working.md) | How AI sessions share the work, hand over, and don't waste money |
| [guide/6-lessons.md](guide/6-lessons.md) | What went wrong, what it cost, and where the kit now stops it |
| [guide/7-lasting.md](guide/7-lasting.md) | Why people keep playing: rewards, pace, depth, coming back |
| [guide/8-design.md](guide/8-design.md) | Is it a good design? One page of questions, starting with what kind of game it is |
| [template/](template) | A tiny game that already runs, saves safely, is tested, and has the way to TestFlight built |
| [KIT-IN-ONE-FILE.md](KIT-IN-ONE-FILE.md) | The rules and the whole guide in one file, for a chat that can't open a repository |

## Start a new game

**With an AI that can open repositories and run commands** (Claude Code, Codex, Grok and others), send this:

> Read AGENTS.md in https://github.com/normiecore/skl and follow it. I want to start a new game. My idea: ...

**In an ordinary chat** (ChatGPT, Claude, Grok), attach [KIT-IN-ONE-FILE.md](KIT-IN-ONE-FILE.md) and send:

> Follow this kit. I want to start a new game. My idea: ...

A chat like that can take you through the brief and the choices. Building needs one that can run commands.

**By hand:**

```
python3 tools/new_game.py "Name of the game" --bundle com.yourname.something --to ../my-game
```

It needs Python 3.10 or newer and nothing else. The new folder explains itself: `python3 tools/path.py` in it says what comes next.

## What only you can do

You are the owner. You say what the game is for, choose between things you can see and try, play on a real phone, and say go. You also hold the accounts and the money. Everything else is for the AI to decide, and to tell you about.

## What it can't do

It can't find the fun for you. It gets you to where you can feel whether it's there sooner, and makes it cheap to change your mind.

The guide holds for any engine. The template is made for **Godot 4.8 and iPhone**, because that is what was proven. For anything else, keep the guide and the order, and replace `template/game` and the build scripts. Android, consoles and PC stores have not been tried with it.
