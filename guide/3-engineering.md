# The game as a system

A game is parts that push on each other: rules, picture, touch, saves, tests, the way to the phone, and the people who play. Most trouble in the first game sat **between** parts, where each side was right by itself. So engineer the joins, not only the parts.

## Four ideas that carry the rest

**1. Promises, each with a proof.** `docs/PROMISES.md` is a table: what we promise, the number, what checks it, when it was last proven. "Runs well" is a wish. "60 frames a second in the fullest scene, on the oldest phone we support, after 20 minutes" can be proven. A promise with no check gets one or gets struck out.

**2. The cheapest check that can catch it.** From cheap to dear:

| Layer | Costs | Catches | When |
| --- | --- | --- | --- |
| Rules and data | seconds | Broken rules, missing words, a thing nobody can get | Every change |
| Played tests | a minute | A round that can't be finished, a page that doesn't fit | Every change |
| Runs that explore | minutes | Touches nobody answers, damaged saves, dead ends months in | Before a build |
| The finished app, opened | ten minutes of a Mac | What only goes wrong in the real program | Every build |
| An AI playing newcomer | much of an allowance | Words that mislead. A clue, no proof | Before a build with something new |
| A real person | their goodwill | Whether it's good | When the rest is clean |

When something is found at one layer, ask which lower one could have found it, and add it there.

**3. Budgets, with room to spare.** Give each scarce thing a number at the start and share it out. New things must fit, or something else gives way.

| Budget | Start with | Why |
| --- | --- | --- |
| Frame time | 60 a second on the oldest supported phone, held at 60 even if the phone can do 120 | Heat. A phone that gets warm slows down |
| Any one view | 180 draws, 260,000 triangles | What held 60 on two recent iPhones with a rich 3D look. A flat game needs far less. Measure your own |
| Longest pause | 100 ms | A stutter is felt more than a lower rate |
| Save | 700 KB for everything kept in the player's cloud | Apple's small cloud store holds 1 MB for an app |
| The full check | 5 minutes | People stop waiting for it, and every minute is paid for |
| Attention | One new thing at a time | See stage 6 |

Aim for 80% of a budget. The last fifth is used up by joining things that each fitted alone.

**4. Loops, with their length.** Improvement comes from going round, so the length of a loop decides how fast the game gets good.

| Loop | Aim for |
| --- | --- |
| Change, then see it | seconds: run the game on the computer, one test by name |
| Idea, then the owner has it in the hand | an hour: a trial page or a test build |
| Merge, then on a phone | half an hour |
| A tester says something, then we know | three hours or less, by itself |
| Fault found, then mended for testers | the same day |

When things feel slow, find the longest loop and shorten that one.

## The parts, and what may cross between them

```
 touch ─▶ play ─▶ rules ─▶ state ─▶ save
                    │         │
                    ▼         ▼
                  events ─▶ picture, sound, words
```

- **`core/`: rules and state.** Plain data in, plain data out. No nodes, no pictures. It runs without a screen, so a month can be played in seconds.
- **`play/`: what a touch means.** Turns touches into calls to the rules.
- **`ui/` and `look/`: what is seen and heard.** Reads the state and never changes it.
- **One clock and one source of chance,** `core/clock.gd` and `core/luck.gd`. Nothing else asks for the time or a random number. This is what makes tests repeat exactly, and it is very hard to add later.
- **Content is data,** one list for each kind of thing, with a test that every line is complete.
- **At every join with somebody else's system** (Apple, a server, an older build, another phone) expect the wrong type, nothing at all, a very late answer, and the same answer twice.

## Saves: the one thing that must not break

A player forgives a crash. They don't forgive losing what they made. The template does all of this in `core/save_file.gd` and `core/mend.gd`:

1. **Write beside, read back, then swap.** New file, check it opens, keep the old one as the last good one.
2. **Never write over what can't be read.** Put it aside, open the newest kept copy, tell the player.
3. **Keep a few days,** and the one from before each new build.
4. **Refuse the future.** A save from a newer build is left alone, and the player is asked to update.
5. **Mend on opening.** Missing parts are made. Wrong ones are repaired. **Unknown ones are carried along,** because they come from a newer build.
6. **The version goes up only when an older build would spoil it.** A new part or a new id is safe. A new meaning for something old isn't.
7. **An id that has shipped is never renamed or used again.**
8. **Plain JSON.** Text keys, numbers, text, lists. Numbers come back from JSON as decimals, so compare them with care.
9. **Keep a real save from every build** that changed what a save holds, in `game/tests/saves`. A test opens them all, for good.

Do this before the first tester has the first build. In the first game testers asked "is my progress saved?" on day one, and from then on every update had to keep that promise.

## Tests that mean something

- **The real game, played by touch,** with no screen, at a fixed frame rate, a set clock and set luck. A failure is then there again when you look for it.
- **A script error fails the test.** Godot prints one and carries on, so a test can pass over a broken game.
- **A stand-in can lie.** A test that pretends to be Apple knows only what you believe about Apple. The worst crash in the first game got through because the stand-in said `true` where the real phone said `1`. Whatever is pretended in tests is asked for once in the finished app.
- **Failing now and then is a fault,** in the test or in the game. Find out which on the same day. Never just run it again.
- **Test what was promised, not how it is built.** A test that repeats the code breaks with every tidy-up and catches nothing.

### Runs that explore

- **The stranger** touches the whole screen, and everything on it. Every touch must be answered by something, and nothing may be stuck afterwards. `scripts/test.py stranger`.
- **The vandal** breaks each piece of a save in turn: missing, wrong type, absurd number. The game must open every time.
- **Fits:** every page on the smallest and largest phone, with the usual and the largest words. Nothing cut off, nothing too small to touch.

### The automatic player

A script that plays by the rules alone, no picture, for as long as you promise the game lasts: a hundred days, or five hundred rounds. Give it habits: every day, once a week, in a hurry, only builds, never talks to anybody.

Have it print what is dull or stuck as well as what is broken: when the last new thing was seen, what piles up unused, who waits for what, how large the save is. **Before believing a gap, check that the player could do what a person would.** About half the first findings were the automatic player's own limits.

Write it as soon as there is a loop that repeats. It is the only way to see month three in month one.

## What goes wrong, and what catches it

Go through this list for every new part. Add rows.

| What could fail | What the player sees | What catches it |
| --- | --- | --- |
| Ended in the middle of a save | Progress gone | Write beside and swap. Tested by leaving half a file |
| Phone full | Saves stop in silence | The write says no, the game tells the player |
| Older build opens a newer save | Things vanish | Refuse the future |
| Clock moved | Everything ripe, or nothing for a year | One clock, and waits that never reach further ahead than they can |
| A call, or a look at another app, in the middle of a touch | A thing stuck to the finger | Treat "cancelled" as let go. Save on the way out |
| Two pieces of work, each fine alone | Works in both, breaks together | Join them early, run everything on the joined version |
| Works on the computer, not in the app | Closes on opening | Open the finished app before it is sent |
| Runs warm | Slow after 15 minutes | 20 minutes on a real phone |

## Another engine?

Keep all of this and replace the pieces. An engine will do if it can: run without a screen from the command line, hold a fixed step, build for the phone from a script, and keep its files as text that can be compared. Choose by those four before choosing by looks: in the first game the look came from models and light far more than from the engine.
