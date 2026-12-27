# The path, from idea to public beta

Nine stages. Each has a **gate**: a few things that must be true before the next stage leans on it. In a game made from the kit, `python3 tools/path.py` keeps track, and every gate is closed with its proof.

The stages exist to settle [the problems every game meets](0-problems.md) early. If one of them would be settled sooner or cheaper by another order, change the order.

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
- **What kind of game it is, and the two or three feelings it's for.** Every later part has to serve one. [Questions](8-design.md#first-what-kind-of-game-is-it).
- **The feeling,** as a short run of moments, such as: notice something, touch it, a lovely view, a surprise.
- **Three pillars.** Every later idea must serve one.
- **What it will not be.** Name the usual parts of the genre you are leaving out. This list saves more work than the pillars.
- **Two or three loved games or films, and one to avoid.** Ask what about each. "The nostalgia of A with the exploring of B" is an answer you can design from.

Then answer the **opening decisions**, each with your recommendation, in one message: 1. flat or 3D, and does the view move? 2. the two or three verbs the player does most, 3. what the player is on the screen (a hand, a character, a thing), 4. real time, game time or turns, 5. alone, or with others, and if others then live or not, 6. how the phone is held, with one hand or two, 7. how small the first release is, 8. how it earns, or that it doesn't.

Say in the brief [what lasting means here](7-lasting.md#first-what-should-lasting-mean-here), and what the game will never do to keep people.

Then go down [the problems](0-problems.md#using-the-list-for-your-game) with `python3 tools/path.py problems`. For each: the test that will tell, the answer you already have, or why it doesn't apply. Add the two or three this kind of game dies of. Choose the worst and least sure one to test first, even if that means a trial before stage 1.

**Why.** Eight questions answered in one sitting gave enough to start on the same evening. The time to pay for a wrong answer to 5 and 6 is now: playing together and the way the phone is held touch every part.

**Gate**
- `brief-agreed` The owner has read the page and said yes, or changed it.
- `opening-decisions` All eight have an answer in `docs/DECISIONS.md`, each marked as the owner's or the AI's.
- `problems-sorted` Every problem has a test planned, an answer, or a reason why it doesn't apply, and you can say which comes first.

## 1. Pipe

**Do, beside stages 0 and 2.** Get the template's placeholder through the whole way, from a change to a phone. The steps are in [4-shipping.md](4-shipping.md).

**Why first.** The slow parts belong to Apple and the owner: an agreement, a key, a record for the app. Every one is a wait. An empty game that arrives also proves that signing, version numbers and saving work, before there is anything to lose. And from here on every question can be asked on a real phone.

**Gate**
- `checks-green` A pull request ran the checks on GitHub and passed.
- `main-locked` Main takes only pull requests with green checks.
- `on-a-phone` The placeholder was installed from TestFlight on the owner's phone. Write down the build number.

## 2. Look and feel

Two separate questions. A look can be judged in a picture. A feel can't.

**Do, look.** Find out what the owner wants to look at before anything is made in that style. How depends on what is open: [settling taste cheaply](2-deciding.md#settling-taste-cheaply). Whatever the way, it ends the same: the finalists run live **on the phone**, inside the drawing limits, and only that choice counts.

**Do, feel.** Build the one action the player will do most, and the camera, as a bare trial with nothing around it. Give it weight: it answers at once, moves, sounds and settles. Let the owner play with it for two minutes, say nothing, and ask what they expected to happen.

**Then write it down:** `docs/DESIGN.md` gets the look in words somebody else could draw from, and `docs/PROMISES.md` gets the drawing budget that look needs.

**Why.** In the first game the picture that won the knockout was beaten by another as soon as both ran live. The "washed out" look everyone blamed on the engine was models, light and one bug. And the first playable was turned down over its camera, which nobody had tried by itself.

**Gate**
- `look-chosen` Chosen from things running on a phone, with what it beat and why.
- `look-affordable` A number from a real phone: frames a second in the heaviest scene you can fake, with room to spare.
- `feel-chosen` The owner has used the main action and the camera by hand and wants to keep them.

## 3. First playable

**Do, on paper first.** The reward table and the arrows from [why people keep playing](7-lasting.md#find-out-early), [a review by reading](2-deciding.md#read-it-before-anyone-plays-it), and each common choice against [the five tests](8-design.md#is-this-choice-interesting).

**Do.** The smallest full round: begin, do the main thing, get something for it, see a change that stays, stop, come back. Placeholder art is fine where it isn't the point. Rules apart from picture, saves as in [3-engineering.md](3-engineering.md#saves-the-one-thing-that-must-not-break), a test for each rule.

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

**Do.** Read [why people keep playing](7-lasting.md). Look for what people liked **unasked** and build on that. Before adding, answer for each new thing: Does it lead somewhere? Does it change something already there? What does it cost the screen, the frame and the player's head? Which pillar, and which of the feelings? Prefer the third use of a thing that exists to a new thing.

- **An order for new things.** Everything can ship at once. The player meets it one at a time, each opened by using the one before.
- **An automatic player** that lives through weeks or a hundred rounds by the rules alone, in minutes. It finds dead ends, piles of useless stuff, stretches with nothing new, and saves that grow too large. See [3-engineering.md](3-engineering.md#the-automatic-player).
- **One network, not a heap.** Draw what feeds what. A thing with no arrow out is a dead end, and players feel it.

**Why.** Testers called activities pointless after a day when nothing came of them. The automatic player found stories that stood still for months and materials nobody could ever use up, which no person would have had the time to find.

**Gate**
- `reason-to-return` In one sentence, why someone opens it on day 2, day 7 and day 30, or in round 2, 10 and 50.
- `long-play-clean` The automatic player got through the length you promise with no dead end, no error and a sound save.
- `came-back` At least two testers came back on their own on a later day. Say how you know.

## 7. Harden

**Do.** Freeze: nothing new, only mends. Go down `docs/PROMISES.md` and prove every line on the **exact version** that goes out: strangers' touches, damaged saves, saves from every earlier build, largest words, smallest phone, no sound, no network, a full phone, a call in the middle. Measure a real phone for 20 minutes, warm.

Write down what leaves the phone, and make the privacy page say exactly that. Go through `docs/CREDITS.md`: every licence that asks to be named is shown in the game, the engine's first.

**Gate**
- `promises-proven` Every line of `docs/PROMISES.md` has a proof from this version, or a written "not proven, because".
- `twenty-minutes` Frames, longest pause and heat after 20 minutes on a real phone.
- `privacy-true` The privacy page says what leaves the phone, and the owner has said yes to the words.

## 8. Public beta

**Do.** In this order: a public page for privacy and support on an address of your own, the contact for Apple's reviewer, a build that may leave the team, Apple's beta review, and then the owner's go for the link. Steps in [4-shipping.md](4-shipping.md#the-public-beta).

Start with a small limit on how many can join. Look at crashes on the same day, before raising it.

**Gate**
- `pages-public` Privacy and support pages are online, and the address is the game's own.
- `review-passed` Apple's beta review approved this build.
- `owner-go` The owner said go **for the public link**, in so many words.
- `can-stop` You have switched the link off and on once, and know how to send a mend within the hour.

## After that

Carry on in rounds: look, cheapest check first; choose one to three things; mend the need behind each; prove it; write down what was learned. Bring what would help the next game back to this kit.
