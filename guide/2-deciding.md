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

## Settling taste cheaply

**The problem.** Nobody can say in words what they want to look at or hold. They know it when they meet it. If they first meet it in the finished game, it is made twice.

So the aim is the owner's honest reaction, to the real question, before anything rests on the answer. Any way of getting it will do. It is good when:

- **It asks one thing.** Everything else is the same, or they judge that instead.
- **It is as rough as it can be,** and no rougher. Mood can be judged from a picture, movement only by moving, comfort only on the phone in the hand.
- **What could sway them is out of sight:** who made it, how, how long it took, which one you like.
- **What can't be done is said** before the choice counts. A favourite the phone can't run is a disappointment you arranged.
- **It leaves a reason,** not only a winner, so the next hundred small choices follow from it.

Then choose a way by what is open:


| The question | Method |
| --- | --- |
| What do they love at all? | Ten pictures or games from elsewhere, and "what about it?" for each. An hour, nothing made |
| What should the whole thing look like, with the field wide open? | Many rough looks, compared [without saying how each was made](#the-blind-knockout) |
| Which of a few that could really be built? | [Live finalists](#live-finalists) on the phone |
| Will the style hold across the game? | One finished corner, with one of each kind of thing in it |
| It's nearly right, but something is off | [One fault, four mends](#one-fault-four-mends) |
| How should it move, turn, feel, sound? | [Trial in the hand](#trial-in-the-hand) |
| Is this change better? | Before and after, same view, same light, side by side |
| Which of a few directions? | [A card](#a-card) |
| The owner has an idea | [The need behind it](#the-need-behind-it) |
| Is this new thing any good? | [Borrow a lens](#borrow-a-lens) |
| Why does this fall flat? | [Is it a good design?](8-design.md) |
| What did we forget? | [Read it before anyone plays it](#read-it-before-anyone-plays-it) |
| Somebody sent an article or a trend | [True, untrue, ours](#true-untrue-ours) |

---

These are ways that worked once, or are known to work. Replace any of them with something better for your question.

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

1. Find the cause first. Look for a bug: it was partly one, both times. With a rule, ask whether [the rule is wrong or how it's presented](8-design.md#is-the-rule-wrong-or-how-its-presented).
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

### Read it before anyone plays it

A review by reading, with no player and no phone. After one, 52 past reports from testers were sorted again: about 36 could have been found this way first. (One person's judgement, looking back.) Do it on paper before building a part, and again when it's in.

**1. Things and actions.** List every thing a player can meet or own. For each: can they name it, find it, move it, use it, sort many of them, undo it, give it away? Each gap is on purpose, or a fault.

**2. Guide words.** For each step a player takes: what if it doesn't happen, there's too much, too little, too early, too late, twice, or backwards?

**3. Is it true?** Hold every sentence in the game against what the game does today.

**4. The known rules** for software people use: it says what's going on, speaks plainly, lets them back out, prevents slips, looks the same everywhere, doesn't make them remember. Then the platform's own advice on access for all.

**5. Others' complaints.** Look at what players of the nearest three games wish for. They tested it for you.

Sort what you find: clear faults are mended at once. What changes how the game plays goes to the owner as a list in order, the first few recommended.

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
