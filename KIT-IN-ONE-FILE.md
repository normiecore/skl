<!-- Made by tools/check_kit.py. Change the files it is made from, not this one. -->

This is the whole starter kit in one file, for an AI that can't open the repository. The template and the tools are at https://github.com/normiecore/skl.

---

# For the AI doing the work

You are helping **the owner** make a game, from idea to public beta. This page is enough to begin. Open the rest when a line sends you there.

## Which of these are you doing?

- **Starting a new game.** Do steps 1 to 4 below.
- **Carrying on with a game made from this kit.** You are in the wrong repository. Go to the game's own and read its `AGENTS.md`.
- **Improving the kit itself.** Read "Changing this kit" at the end.

## Starting a new game

1. **Read** [guide/1-path.md](#the-path-from-idea-to-public-beta) and [guide/2-deciding.md](#how-to-decide) in full. Skim the headings of the others, so you know what is there.
2. **Get the brief** (stage 0 of the path). Take what the owner has said already and fill in the rest with your own suggestions. Ask only what you can't suggest, all in one message, each with your recommendation, so that "go with yours" is a full answer.
3. **Make the game's folder:** `python3 tools/new_game.py "Name" --bundle com.owner.codename --to ../folder`. The bundle ID can never change once Apple has it, so use a neutral code name and not the title. Put the folder in a new **private** repository. Ask before making one if you weren't told to.
4. **From then on work there.** Its `AGENTS.md` has the daily rules, and `python3 tools/path.py` says what stage it is at and what is still open.

If you can't run commands, do stages 0 and 2 in the chat, write out `docs/BRIEF.md` and `docs/DECISIONS.md` in full, and tell the owner that building needs an AI with a computer.

## The rules, whatever the game

1. **Sort every choice before you make it.** A fact: look it up or measure it. A detail that can be undone: decide, do it, say so. Taste: show, don't describe. Money, accounts, law, anything public, a new direction: the owner decides. [How](#how-to-decide)
2. **An idea from the owner is an example of a need.** Say what a player is missing, name an answer the owner didn't, recommend one. A fault, a "yes" or "do X" is different: do it.
3. **The riskiest thing first.** What could sink the game gets the smallest test that would show it, before anything is built on top.
4. **Nothing is proven until it ran where it will run.** Say which it was: measured on the phone, measured on a computer, estimated, or not known.
5. **Every promise has a check.** When something breaks, mend it, find everything like it, and add the rule to the cheapest check that would have caught it.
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

---

# The path, from idea to public beta

Nine stages. Each has a **gate**: a few things that must be true before the next stage leans on it. In a game made from the kit, `python3 tools/path.py` keeps track, and every gate is closed with its proof.

Three rules hold for all of them.

- **A gate is closed by evidence.** A picture, a number, a build number, the owner's words. "Done" is no evidence.
- **Stages can overlap, gates can't be skipped in silence.** Stage 1 runs beside 0 and 2, because Apple is slow. If a gate doesn't fit this game, skip it with a written reason.
- **Going back is normal.** If a later stage shows that an earlier answer was wrong, open that gate again. It is cheap before stage 6 and dear after it.

| | Stage | The question it answers | Ends when |
| --- | --- | --- | --- |
| 0 | Brief | What is this, and for whom? | One page the owner agrees with |
| 1 | Pipe | Can we get anything onto a real phone? | An empty game arrives through TestFlight |
| 2 | Look and feel | Does it look and move like something I want? | The owner has chosen a look and enjoys the main action, on a phone |
| 3 | First playable | Is the core worth repeating? | One full round, saved, that somebody wants to play again |
| 4 | First ten minutes | Does a stranger get it without help? | A newcomer succeeds at something, unaided |
| 5 | First testers | What do real people do with it? | Three to five people play, and what they say comes back by itself |
| 6 | Depth | Why come back tomorrow, and next month? | The return is measured, not hoped for |
| 7 | Harden | Will it hold up? | Every promise is proven on the build that goes out |
| 8 | Public beta | May strangers in? | The link is on, and can be switched off |

**How long.** In the game this came from, the first playable build reached testers about four hours after the first message, and the look was settled two and a half hours later. Apple got the open beta five days after the start. Most of the days went into stages 4 to 6. A smaller game should need less, and a day of an owner not looking stops everything that waits for taste, so ask early for what needs a person.

---

## 0. Brief

**Do.** Fill in `docs/BRIEF.md` with the owner. One page:

- **One sentence:** what the player does, and what makes it unlike others.
- **The player's moment:** when and where they play, with how much attention, for how long. "On the couch with the news on" rules out more bad ideas than any genre does.
- **The feeling,** as a short run of moments, such as: notice something, touch it, a lovely view, a surprise.
- **Three pillars.** Every later idea must serve one.
- **What it will not be.** Name the usual parts of the genre you are leaving out. This list saves more work than the pillars.
- **Two or three loved games or films, and one to avoid.** Ask what about each. "The nostalgia of A with the exploring of B" is an answer you can design from.

Then answer the **opening decisions**, each with your recommendation, in one message: 1. flat or 3D, and does the view move? 2. the two or three verbs the player does most, 3. what the player is on the screen (a hand, a character, a thing), 4. real time, game time or turns, 5. alone, or with others, and if others then live or not, 6. how the phone is held, with one hand or two, 7. how small the first release is, 8. how it earns, or that it doesn't.

Then write `docs/RISKS.md`: the five things most likely to sink this game, and the smallest test that would tell. Order by "how bad" times "how unsure".

**Why.** Eight questions answered in one sitting gave enough to start on the same evening. The time to pay for a wrong answer to 5 and 6 is now: playing together and the way the phone is held touch every part.

**Gate**
- `brief-agreed` The owner has read the page and said yes, or changed it.
- `opening-decisions` All eight have an answer in `docs/DECISIONS.md`, each marked as the owner's or the AI's.
- `risks-listed` Five risks, each with the smallest test that would tell.

## 1. Pipe

**Do, beside stages 0 and 2.** Get the template's placeholder through the whole way, from a change to a phone. The steps are in [4-shipping.md](#getting-it-onto-phones).

**Why first.** The slow parts belong to Apple and the owner: an agreement, a key, a record for the app. Every one is a wait. An empty game that arrives also proves that signing, version numbers and saving work, before there is anything to lose. And from here on every question can be asked on a real phone.

**Gate**
- `checks-green` A pull request ran the checks on GitHub and passed.
- `main-locked` Main takes only pull requests with green checks.
- `on-a-phone` The placeholder was installed from TestFlight on the owner's phone. Write down the build number.

## 2. Look and feel

Two separate questions. A look can be judged in a picture. A feel can't.

**Do, look.** A blind knockout, see [2-deciding.md](#the-blind-knockout). Then make the best two to four run live **on the phone** and let the owner choose again. Only that second choice counts.

**Do, feel.** Build the one action the player will do most, and the camera, as a bare trial with nothing around it. Give it weight: it answers at once, moves, sounds and settles. Let the owner play with it for two minutes, say nothing, and ask what they expected to happen.

**Then write it down:** `docs/DESIGN.md` gets the look in words somebody else could draw from, and `docs/PROMISES.md` gets the drawing budget that look needs.

**Why.** In the first game the picture that won the knockout was beaten by another as soon as both ran live. The "washed out" look everyone blamed on the engine was models, light and one bug. And the first playable was turned down over its camera, which nobody had tried by itself.

**Gate**
- `look-chosen` Chosen from things running on a phone, with what it beat and why.
- `look-affordable` A number from a real phone: frames a second in the heaviest scene you can fake, with room to spare.
- `feel-chosen` The owner has used the main action and the camera by hand and wants to keep them.

## 3. First playable

**Do.** The smallest full round: begin, do the main thing, get something for it, see a change that stays, stop, come back. Placeholder art is fine where it isn't the point. Rules apart from picture, saves as in [3-engineering.md](#saves-the-one-thing-that-must-not-break), a test for each rule.

Build **one** of everything before two of anything.

**Why.** Content can't mend a core that isn't fun, and hides that it isn't. If the owner doesn't want a second go, go back to stage 2 with what they said.

**Gate**
- `round-complete` One whole round can be played, on a phone, from a fresh start.
- `save-survives` A game saved by the last build opens in this one, and a damaged one is not written over.
- `second-go` Somebody finished a round and chose to start another. Write down what they said.

## 4. First ten minutes

**Do.** Play it as somebody who knows nothing. Then measure:

| Measure | Aim for |
| --- | --- |
| Until the player does something by themselves | 10 seconds |
| Until something they did visibly worked | 60 seconds |
| Until they own, make or change something that stays | 5 minutes |
| Longest stretch with nothing to do or wonder about | 30 seconds |
| Words to read in the first minute | under 30 |

These are starting points and were not tested as numbers. Change them for your game, and write down why.

Guide in this order, and stop at the first that works: the thing itself looks touchable, then somebody or something looks at it, then a small mark, then words, once.

Then **watch one person** who has never seen it, for ten minutes, in silence. The script is in `docs/TESTERS.md`. One person finds the biggest fault.

**Why.** The first tester build looked good and played well, and had nothing to do after thirty seconds. Someone who isn't hooked doesn't come back, and doesn't tell you why either.

**Gate**
- `first-ten-measured` The five numbers, from a fresh start on the current build.
- `stranger-watched` One person who never saw it did one errand unaided, watched in silence. If they couldn't, mend it and watch another.

## 5. First testers

**Do.** Three to five people the owner knows, by TestFlight's internal group, which needs no review. Each build says in a few lines what's new and how to send feedback. What they send goes into the repository by itself, in their words, without their names.

For each report ask three things. **What were they trying to do? What else has the same fault? Which cheap check would have caught it?** Mend all three.

Keep `docs/TESTERS.md`: what was said, on which build, what came of it.

**Why.** Every fault a tester reports that you could have caught costs you one they would have found. And testers' homes, levels or scores are real from the first day: promise that updates keep them, and hold to it.

**Gate**
- `testers-playing` At least three people have opened it on two different days.
- `feedback-flows` One piece of feedback and the crash counts have arrived without anybody passing them on.
- `reports-swept` Every report so far is mended, turned down with a reason, or listed.

## 6. Depth

**Do.** Look for what people liked **unasked** and build on that. Before adding, answer for each new thing: Does it lead somewhere? Does it change something already there? What does it cost the screen, the frame and the player's head? Which pillar? Prefer the third use of a thing that exists to a new thing.

- **An order for new things.** Everything can ship at once. The player meets it one at a time, each opened by using the one before.
- **An automatic player** that lives through weeks or a hundred rounds by the rules alone, in minutes. It finds dead ends, piles of useless stuff, stretches with nothing new, and saves that grow too large. See [3-engineering.md](#the-automatic-player).
- **One network, not a heap.** Draw what feeds what. A thing with no arrow out is a dead end, and players feel it.

**Why.** Testers called activities pointless after a day when nothing came of them. The automatic player found stories that stood still for months and materials nobody could ever use up, which no person would have had the time to find.

**Gate**
- `reason-to-return` In one sentence, why someone opens it on day 2, day 7 and day 30, or in round 2, 10 and 50.
- `long-play-clean` The automatic player got through the length you promise with no dead end, no error and a sound save.
- `came-back` At least two testers came back on their own on a later day. Say how you know.

## 7. Harden

**Do.** Freeze: nothing new, only mends. Go down `docs/PROMISES.md` and prove every line on the **exact version** that goes out: strangers' touches, damaged saves, saves from every earlier build, largest words, smallest phone, no sound, no network, a full phone, a call in the middle. Measure a real phone for 20 minutes, warm.

Write down what leaves the phone, and make the privacy page say exactly that.

**Gate**
- `promises-proven` Every line of `docs/PROMISES.md` has a proof from this version, or a written "not proven, because".
- `twenty-minutes` Frames, longest pause and heat after 20 minutes on a real phone.
- `privacy-true` The privacy page says what leaves the phone, and the owner has said yes to the words.

## 8. Public beta

**Do.** In this order: a public page for privacy and support on an address of your own, the contact for Apple's reviewer, a build that may leave the team, Apple's beta review, and then the owner's go for the link. Steps in [4-shipping.md](#the-public-beta).

Start with a small limit on how many can join. Look at crashes on the same day, before raising it.

**Gate**
- `pages-public` Privacy and support pages are online, and the address is the game's own.
- `review-passed` Apple's beta review approved this build.
- `owner-go` The owner said go **for the public link**, in so many words.
- `can-stop` You have switched the link off and on once, and know how to send a mend within the hour.

## After that

Carry on in rounds: look, cheapest check first; choose one to three things; mend the need behind each; prove it; write down what was learned. Bring what would help the next game back to this kit.

---

# How to decide

The final choice belongs to one game. The way it was made can be used again. So write down the question, how it was tested and why the answer won. The answer itself may be the least useful part.

## First, sort it

| Kind | How to know | Who | What to do |
| --- | --- | --- | --- |
| **Fact** | Somebody could be wrong about it | The AI | Look it up or measure it. Never ask the owner to guess, and never vote on it |
| **Detail** | Can be undone after they've seen it | The AI | Decide, do it, say so in one line |
| **Taste** | Two sensible people would differ | The owner | Make it visible or playable, then ask |
| **Owner's** | Money, accounts, law, anything public, people's data, what the game is | The owner | One question, your recommendation, and wait |

Most stalls come from sorting wrong. Asking about details tires the owner. Deciding taste alone gets redone. Treating a fact as taste ("which engine looks best?") gives a confident wrong answer.

**When you can't wait.** Go on with the option you recommend if it can be undone, and say that you have.

## Which method, for which question of taste

| The question | Method |
| --- | --- |
| What should the whole thing look like? | [Blind knockout](#the-blind-knockout), then [live finalists](#live-finalists) |
| It's nearly right, but something is off | [One fault, four mends](#one-fault-four-mends) |
| How should it move, turn, feel, sound? | [Trial in the hand](#trial-in-the-hand) |
| Is this change better? | Before and after, same view, same light, side by side |
| Which of a few directions? | [A card](#a-card) |
| The owner has an idea | [The need behind it](#the-need-behind-it) |
| Is this new thing any good? | [Borrow a lens](#borrow-a-lens) |
| Somebody sent an article or a trend | [True, untrue, ours](#true-untrue-ours) |

---

### The blind knockout

Two at a time, keep one, until one is left. Nobody knows how each was made.

**Why it works.** Choosing between two is easy and quick on a phone, and rating twenty is neither. Hiding the maker matters because people vote for a name they respect or a method they've heard is better. What you want to know is what pleases, before what it costs.

**How**
1. **Fix one scene:** same subject, framing, time of day and size for all. Otherwise people choose the nicer sunset.
2. **Ten to twenty truly different looks.** Different shapes, materials and light. Variations of colour don't count. Fewer is better than padding.
3. **Include what you have now,** unmarked. If it goes out early, that says a lot. If it wins, stop.
4. **Know the limits before you start, show them at the end.** For each, note whether the target phone could run it: yes, with cuts, or only as a still. Don't tell during the picks, or you'll be told what they think is allowed. Always tell at the reveal, or something impossible wins unnoticed.
5. **Keep the last four, not just the winner.** They show what the owner likes in common, and you will need a runner-up.

`python3 tools/knockout.py FOLDER` in the game's folder makes the page: one file, works on a phone, with undo, full-screen view, a reveal, and a button to copy the result. It takes short films too.

**What to write down:** the last four, what they share, what went out first, and the limits.

### Live finalists

A picture is a promise. Make the last two to four **run on the phone** in the real engine, and choose again.

Say for each what it lost on the way. Give one number with each: frames a second on that phone.

**Why.** In the first game one look won the knockout and another was chosen once both ran live. The AI's own forecasts of what each would lose were wrong for two out of four.

### One fault, four mends

The owner says "it's a bit washed, but I don't want just more colour". They have named a symptom.

1. Find the cause first. Look for a bug: it was partly one, both times.
2. Make four mends that each change **one** thing, beside the untouched picture.
3. Say in three words what each changes. Leave out the one they told you they don't want.

### Trial in the hand

Movement, touch, camera, timing and sound can't be judged from words or stills.

- Build the bare action, in a page or a test build, with nothing around it. Hours, not days.
- For timing, give the same moment at two or three speeds, and one that is wrong on purpose, so there is an edge.
- Say nothing about what to expect. Ask: "What did you think would happen?"
- Watch for **comfort**. Fast zooms made the owner dizzy, and the quick fade offered as a cure was worse. Slow and still is the safe default, and the other goes in the settings.

**Why.** One question about a camera move took five answers and four changes of mind while it was described in words, and one look when three clips lay side by side.

### A card

For a plain choice. The owner may read it on a phone, between other things.

- The question in about twelve words, verb first.
- Two to four options. Under each, what happens if it's chosen.
- One recommendation and why, in a sentence.
- **One card at a time.** Never ask the same thing again in other words.

### The need behind it

The owner says "maybe a forge with three tools". Building a forge with three tools is the usual mistake.

1. What is a player missing when somebody says this? (Here: a reason to keep materials.)
2. How do three good games answer it?
3. Name at least one answer that the owner didn't.
4. Recommend one that fits a pillar, and say what it would cost.

Keep their words beside your reading, so a wrong reading can be seen. This is for ideas and for complaints. When they say "do X", do X.

### Borrow a lens

Before building something new, look at it through a few known questions. They find gaps before testers do.

- **What is this, what do I do with it, how do I undo it, and if it says no, where do I go?**
- **The errand:** can somebody new do one plain errand here?
- **The unlabelled door:** covered words, one object. Does it look like what it does?
- **The toddler:** touch everything. Does each thing answer?
- **The look-away:** put the phone down for a minute. Did that cost the player anything? For a calm game it mustn't. For a tense one, is it meant to?
- **The third time:** is it still pleasant when you've done it three times in a row?

### True, untrue, ours

For advice from posts, videos and other games. Sort each claim: is it true, is it true only for another kind of game, and does this game have the need? Bring back the few that pass, in order. In the first game about half of what was sent passed, and shaking the screen in a calm game was not in that half.

---

## Reading the owner

- **Delight is data.** When they get excited, write down exactly what they were doing, in order, and what came next. That run of moments is a recipe. Use it again elsewhere, and don't copy the object it came with.
- **"It feels cheap" means nobody thought about it.** For every part, however small, you should be able to say why it's there and why it looks like that.
- **"Wait", "no", "stop"** apply to everything outward, at once. Work that can be undone may go on.
- **A yes covers what was shown.** "Looks good" about a picture is no go to publish. "Send it when it passes" is.
- **They change their mind.** Good. Keep the last version a step away, and make choices cheap to turn round.
- **They told you once.** If it's in `docs/DECISIONS.md`, don't ask again.

## Say how sure you are

Use the same four words for every claim about what will work.

| Word | Means |
| --- | --- |
| **Proven** | Ran on the real phone, in the real game |
| **Measured** | Counted on a computer, in the real game |
| **Estimated** | Worked out from something measured. Say from what |
| **Not known** | Say what would tell, and how long that takes |

An automatic player or an AI playing newcomer is a clue, never proof. It reads everything and doesn't get bored.

## Writing a decision down

`python3 tools/path.py decide` in a game's folder adds one to `docs/DECISIONS.md`:

- **Question.** What had to be decided.
- **Options.** What was compared, the untouched one included.
- **How.** Method, on what device, who chose.
- **Chosen,** and what was turned down, so that it doesn't come back.
- **Because.** The reason, in the owner's words where there are some.
- **Limits.** What was known about cost and speed, and how sure.
- **Open again if.** What would change the answer.
- **Whose.** The owner's, or the AI's call and open to change.

The last two matter most later. Without "whose", an AI's guess hardens into law within a day. Without "open again if", nobody dares touch it.

---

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

---

# Getting it onto phones

For iPhone, through GitHub, with no Mac of your own. Names of buttons change, so where a page looks different, go by what the step is for.

**Checked on 27 December 2026** for the first game. What the template changed since then is at the end of this page.

## What it costs

| | |
| --- | --- |
| Apple Developer Program | A yearly fee, US$99 in the United States |
| GitHub, private repository | Linux $0.006 a minute, Mac $0.062. The Pro plan includes $18 a month |
| One check with the template | About 3 minutes of Linux |
| One build | About 20 minutes of a Mac, so a little over a dollar |

**Private or public?** Use **one private repository** for each game, with lean checks. A public one has free checks, and that is what the first game used. But then notes need a second repository, every name and address needs a guard, and search engines show players your code. With the checks run once for each finished change, private costs a few dollars a week. The same busy week in the first game's old way of working would have cost about $460.

Set a budget in GitHub billing before the first busy day. When the included amount runs out with no budget set, GitHub refuses every run, builds as well. It happened on the second day.

## Once, in this order

Do the ones marked **owner** first, all together. The rest wait for them.

1. **Owner: Apple Developer Program.** [Join](https://developer.apple.com/programs/enroll/), accept the agreements. Can take a day or more. The name on the account is what the store shows as the seller, so decide now whether it's a person or a company.
2. **Owner: a key.** [App Store Connect](https://appstoreconnect.apple.com/access/integrations/api) > Users and Access > Integrations > Team Keys > +, access **Admin**. It downloads once.
3. **Owner: four secrets** in the game's repository, Settings > Secrets and variables > Actions. Never in a chat, a file or a picture.

   | Name | What |
   | --- | --- |
   | `ASC_KEY_ID` | Key ID, beside the key |
   | `ASC_ISSUER_ID` | Issuer ID, above the list |
   | `ASC_KEY_P8` | The whole text of the `.p8` file |
   | `APPLE_TEAM_ID` | Ten characters, from [Membership details](https://developer.apple.com/account#MembershipDetailsCard) |

4. **AI: run the TestFlight workflow.** It registers the bundle ID, then stops and asks for the app record.
5. **Owner: the app record.** [App Store Connect](https://appstoreconnect.apple.com/apps) > + > New App: iOS, a name nobody has, that bundle ID, any SKU, Full Access. The name can change later. The bundle ID can't, ever, which is why it's a code name.
6. **Owner: a group.** The app > TestFlight > + beside Internal Testing. Tick automatic distribution, add yourself.
7. **AI: lock main.** Settings > Rules > Rulesets: pull request needed, the check called **Checks** needed, nobody may bypass, no force push. On a private repository this needs GitHub Pro.
8. **AI: run it again.** The placeholder arrives on the phone. Stage 1 is closed.

**The name.** Search the App Store and the trade mark registers before anyone gets attached. The first game had to change its name on day two, and the old one lives on in places that can't be renamed. The template keeps the title in one place and uses neutral names everywhere else.

## Every build

1. Everything meant for it is merged, and the notes under "Next build" in `store/beta/releases.md` say what's new, in words for players.
2. The long runs: `scripts/test.py --long`.
3. The owner's go, if there is a **hold**. While an issue labelled `hold` is open, the workflow refuses to send. To let one version through, the owner's issue gets a line `Go: ` and the whole commit.
4. Actions > TestFlight > Run workflow. It runs all checks on that commit, makes the app, **opens it in a simulator**, signs, uploads, labels the commit and puts the notes in TestFlight.
5. A day later: Actions > Tester crashes.

**Why each guard is there**

- *The checks run again on the exact commit.* Two changes that are fine alone can break each other.
- *The app is opened before it's sent.* A crash that every phone had reached testers, because tests on Linux only pretend to be a phone.
- *A hold is a switch.* A note saying "don't send" was read by some sessions and not by others.
- *Internal or outside is chosen per build.* A build uploaded as internal can never go to anyone else. Tick **outside** when friends or the public may get it one day.

**A mend within the hour.** Make a branch called `release/...` from the label of the build testers have, put in only the mend, and run TestFlight on that branch. Then bring the mend to main as well.

## The public beta

Begin a week before you want it. Apple's first review can take from hours to days.

1. **An address of your own,** with a privacy page and a support page. Never point players at a code repository.
2. **What leaves the phone?** List it. If nothing does, say so. The page, the app and Apple's privacy answers must say the same. New things that leave need the owner's yes to the words.
3. **Texts** in `store/beta`: a description, and notes for the reviewer with the way to the main parts in five steps. No sign-in needed? Say that.
4. **Owner: the contact** for the reviewer, typed into App Store Connect > TestFlight > Test Information. Apple takes nothing else on that form until it's there.
5. Friends beta > `prepare`. It makes an outside group with no link.
6. TestFlight with **outside** ticked. Then Friends beta > `send` with that build's number.
7. When `report` says approved, **the owner's go**, then `open` with a small limit such as 50.
8. Crashes and feedback on the same day. Then raise the limit.
9. `close` switches the link off. People who joined keep the game.

Later builds go the same way, often without a full review. A TestFlight build stops working after 90 days, so keep them coming.

## When Apple says no

| It says | It was |
| --- | --- |
| "Authentication failed" and "No profiles found", after adding iCloud, push or the like | Xcode's sign-in couldn't make a new profile. The reason it hides: the new service isn't linked to the app ID in the developer website |
| A build never leaves "processing" | Usually 5 to 30 minutes. After an hour look for an email from Apple |
| Workflow cancelled after 15 minutes in the queue | GitHub had no Mac free. Start it again |
| Agreement or 403 | A new agreement is waiting for the owner in App Store Connect |
| Shown sideways on an iPad | An iPhone app runs there too, and Apple's reviewer may use one. Allow all four ways up on iPad, upright only on iPhone |

Use **rehearse** in the TestFlight workflow to try signing without sending anything.

## What the template changed, and what is untried

The first game's build scripts were used for dozens of uploads. For the template they were cut down and renamed. The game's tests, the Xcode project, the unsigned iPhone app and opening it in a simulator are run by this repository's own checks. **Signing, uploading, `release/` branches, collecting feedback and the outside group have not been run from the template against Apple yet.** Expect the first upload to need a look, and bring what you learn back here.

---

# How the work is done

Most of the game is written by AI sessions that forget everything when they end. So the repository has to remember, and sessions must not trip over each other.

## The repository is the memory

| File, in the game | Holds | Changes |
| --- | --- | --- |
| `AGENTS.md` | The rules and where things are. One page | Seldom |
| `docs/NOW.md` | What we're in the middle of, the exact next step, who waits for whom | Every session |
| `docs/BRIEF.md` | What the game is and isn't | When the owner says so |
| `docs/DECISIONS.md` | Each choice, with its reason and whose it was | With each choice |
| `docs/DESIGN.md` | How it looks, feels and guides, as rules | When a choice makes a rule |
| `docs/PROMISES.md` | What must hold, and its proof | With each promise and each proof |
| `docs/RISKS.md` | What could sink it, and what we know by now | Each week |
| `docs/TESTERS.md` | What people said, and what came of it | With each report |

- **One home for each fact.** Everything else links there. Two copies disagree within a day.
- **Short beats complete.** What nobody reads in the first five minutes might as well not be written. History lives in Git.
- **Links to chats and AI pages die** when the account changes. Copy into the repository anything the game depends on.
- **Test the handover.** Give a fresh session only the repository and ask what comes next. If it needs more than five files or gets it wrong, mend the files.

## One session's day

1. `python3 tools/path.py` and `docs/NOW.md`. Look at open pull requests.
2. **Write the plan before building,** in the pull request or in `NOW.md`: the owner's words, the need, what was decided, the steps. Half a page. Small mends need none.
3. Work on a branch. Run the tests you touched as you go, and all of them once before you push. That costs nothing. GitHub's do.
4. **Save part-way,** at least each time a step is done and before anything long. Unfinished code on a branch is fine. An allowance can run out in the middle of a sentence.
5. Mark the pull request ready when it is finished. That is when the full check runs.
6. Before you stop: `NOW.md` says the next step so exactly that somebody else could do it.

## Several sessions at once

It is fast, and most of the waste came from it. It works when:

- **Each owns an area,** as a list of files. A fault in another's area is passed on, not mended.
- **What they must agree on is written before anyone has code:** names, numbers, who saves what. With that, the third round of joining in the first game had no clashes. Without it, eight in one go.
- **Join early.** Bring unfinished branches together in a throwaway one and run everything there. It showed faults between pieces a day before merging would have.
- **One merges at a time,** in an agreed order, each telling the next.
- **Lists that everyone adds to** (one long constant, one register) clash silently: taking one side drops the other's line with no error. Keep one file for each thing instead.
- **One account at a time.** If the owner uses two, `NOW.md` says which one has the work.

Three or four sessions with clear edges beat ten without. The owner is the narrowest place: more sessions make more to look at.

## Money and allowance

Only half of the changes in the first game passed GitHub's checks the first time. Of 1,901 runs, 303 failed and about 260 were cancelled because a newer version had replaced them. Most failures would have shown on the session's own computer.

- Test at your end first. The full check runs once, on a finished change.
- Mac time costs ten times as much as Linux. Only builds and changes to the build use it.
- Main isn't tested again after every merge. A build tests its own commit.
- A test that fails now and then costs every session a second run. Mend it the day it shows.
- Batch small mends into one pull request.
- Tell the owner before starting something that will use much of their allowance, and give a smaller way.

## What the AI brings to the owner, and when

- At once: something they must do, a choice only they can make, a loss or a leak.
- When finished: the result, and what it depends on.
- Never: progress for its own sake, a choice that can be undone, a tester's question to answer.

Put things they must do **early**. An approval in Apple's console that takes ten minutes can hold up a build for a day.

---

# What went wrong, and what stops it now

From one game, over five days. Each line changed how somebody works. **Kept by** says whether the kit enforces it: a *check* stops you, a *gate* asks for proof, a *rule* relies on you.

## Finding the game

| What happened | What it cost | The rule | Kept by |
| --- | --- | --- | --- |
| The first build looked and played well, and had nothing to do after thirty seconds | A day of rework on the opening, and testers' first impression | The first ten minutes come before more content | Gate 4 |
| The first playable was turned down over its camera | The whole way of touching and looking was built again | Try the camera and the main action by themselves first | Gate 2 |
| "Washed out" was blamed on style and engine | A round of samples. The cause was models, light and a bug that brightened twice | Look for the cause before changing direction | Rule |
| Buttons were ordinary app boxes laid over the scene, and felt cheap | A redesign | Every element has a reason, and belongs to the game's world | Rule |
| Activities were charming and led nowhere | Testers found them pointless after a day | Everything found, made or won can be used or changes something | Gate 6 |
| The game's title was taken | New name on day two. The old one stays in IDs, folders and links for good | Search first. Keep the title in one place and code names neutral | Check: `names_test` |

## Guiding people

| What happened | What it cost | The rule | Kept by |
| --- | --- | --- | --- |
| A tester couldn't find the way, and the AI drafted a message to explain | The owner refused, rightly: they can't message every player | Being stuck is a fault in the game | Rule |
| The helper then talked far too much | Another round to quieten it | World first, words last, once | Rule |
| A touch on a thing did one of two things, by a hidden timer | The owner built a workbench, touched it to use it, and it kept turning | One touch does the main job every time. Other actions are buttons beside it | Rule |
| Touching a flower to move it picked it | Things lost by accident | What uses up, moves or removes shows its choices first, or can be undone | Rule |
| Things refused without a word | Players thought it was broken | Every touch is answered. A no says why, and where to go | Check: `stranger_test` |
| Pages without a way back, and words cut off on small phones | Found by testers, one page at a time | Every page is checked on every size | Check: `fits_test` |
| Mended the one object a tester named | The same fault was reported on three more | Find everything like it | Gate 5 |

## Building

| What happened | What it cost | The rule | Kept by |
| --- | --- | --- | --- |
| An older build opened a newer save and took a floor off a house | Caught in time by trying it | A save says which builds may open it. Older ones refuse | Check: `save_test` |
| Every iPhone crashed on one button. The stand-in for Apple said `true`, the phone said `1` | A hot patch, and a day of crashes at night that nobody saw | Open the finished app before it's sent. Ask it once for whatever tests pretend | Check: `try-in-simulator.sh` |
| Files read during a save came back empty, on iPhones only | A crash after installing | The game data is opened by its whole path | Check: `check_bundle.py` |
| Tests failed now and then | 18 runs that passed on a second try, and trust in the rest | Fixed clock, luck and frame rate from the first day | Check: `test.py` |
| Time and chance were asked for all over the code | Slow to make repeatable afterwards | One clock, one source of luck | Check: `rules_test` |
| Full gardens were blamed on plants. Measuring showed that shadows, scenery and the sea were most of it | Work on the wrong thing | Measure before making anything lighter | Rule |
| Two pieces that each fitted the drawing limit didn't together | A search for savings late in the day | Aim for 80% of any budget | Rule |
| Files grew past 2,000 lines | Sessions clashed in them, and a large clean-up | Split when a second session needs the same file | Rule |

## Shipping and working

| What happened | What it cost | The rule | Kept by |
| --- | --- | --- | --- |
| The included GitHub minutes ran out on the second day | Every run refused until the repository was made public | Lean checks and a budget from the start | Rule, and `check.yml` |
| Making it public put a personal address, names and private links at risk | Guards, a second repository, and the code in search results | One private repository | Rule |
| Half the changes failed GitHub's checks the first time | Most of the $460 the week would have cost | All tests at your end once before pushing | Rule |
| "Don't send yet" was a note | It took luck that no session missed it | A hold that the build itself reads | Check: `check_hold.py` |
| A new service wasn't linked to the app at Apple, and the error said something else | An hour and a half, with testers waiting | Rehearse signing the day a service is added, not the day of the build | Rule |
| Crashes at 11 at night were noticed at 10 the next morning, by chance | Ten hours of testers crashing | Collected by itself, every few hours | `feedback.yml` |
| Another account couldn't open the first one's pages, and drew its own thin version | Trust, and a rebuild of the notes | The repository is the only memory | Rule |
| The owner's yes, wait, no and stop came within one minute | Nothing, because nothing had been started | After "wait", nothing outward until a new go | Rule |

## What worked, so do it again

- **Eight questions with recommendations** on the first evening. Two were changed, the rest stood.
- **The blind knockout.** It ended an argument about engines in 21 taps.
- **A trial that is only the feel.** The one that followed the first rejection got the warmest answer of the week.
- **Naming the moment of delight** and using its shape again: notice, touch, a lovely view, a surprise.
- **Several small builds a day** at the start. Testers' words arrived while the reasons were still fresh.
- **The automatic player.** Fifty lives in an evening. No tester could have told us about month four.
- **Pretend newcomers with habits:** one skips all words, one touches everything, one is in a hurry. Seven of twelve tripped over the same line.
- **Keeping a save from every build.** Every later change was tried against all of them.
- **Words like "wait" taken at their word.**

## Not known yet

Written before that game reached the store. Nothing here says how to sell a game, earn with it or keep strangers playing, and the ten-minute script had not been tried with a stranger. When a game gets further, add what it taught.
