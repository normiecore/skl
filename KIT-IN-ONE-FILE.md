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

1. **Read** [guide/0-problems.md](#the-problems-every-game-meets) and [guide/1-path.md](#the-path-from-idea-to-public-beta) in full. Skim the headings of the others, so you know what is there.
2. **Get the brief** (stage 0 of the path). Take what the owner has said already and fill in the rest with your own suggestions. Ask only what you can't suggest, all in one message, each with your recommendation, so that "go with yours" is a full answer.
3. **Make the game's folder:** `python3 tools/new_game.py "Name" --bundle com.owner.codename --to ../folder`. The bundle ID can never change once Apple has it, so use a neutral code name and not the title. Put the folder in a new **private** repository. Ask before making one if you weren't told to.
4. **From then on work there.** Its `AGENTS.md` has the daily rules, and `python3 tools/path.py` says what stage it is at and what is still open.

If you can't run commands, do stages 0 and 2 in the chat, write out `docs/BRIEF.md` and `docs/DECISIONS.md` in full, and tell the owner that building needs an AI with a computer.

## The rules, whatever the game

1. **Sort every choice before you make it.** A fact: look it up or measure it. A detail that can be undone: decide, do it, say so. Taste: show, don't describe. Money, accounts, law, anything public, a new direction: the owner decides. [How](#how-to-decide)
2. **An idea from the owner is an example of a need.** Say what a player is missing, name an answer the owner didn't, recommend one. A fault, a "yes" or "do X" is different: do it.
3. **Find out early.** For whatever could go wrong, take the earliest moment and the cheapest test that would show it, before anything is built on top. The worst and least sure first. [How](#the-problems-every-game-meets)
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

---

# The problems every game meets

Read this first. It is the middle of the kit, and the rest serves it: the [path](#the-path-from-idea-to-public-beta) says when, [deciding](#how-to-decide) and [engineering](#the-game-as-a-system) say how.

Games differ, and the ways they get into trouble hardly do. So the kit isn't a list of techniques to copy. It is a list of problems, each with **the earliest moment it can be found out or settled**, and several ways to do that. Choose the way that fits this game, or a better one.

## Move it earlier

Being wrong gets dearer with everything built on top. A wrong camera costs an hour as a bare trial, and a week once twenty places were laid out for it. The skill is asking early enough, in a form cheap enough to ask.

From one real game:

| What was wrong | Found | Could have been found |
| --- | --- | --- |
| The camera and touch felt bad | After the first playable was built, and it was turned down | By trying only the camera, before anything stood in front of it |
| Nothing to do after thirty seconds | By testers | By writing the first five minutes down as a list, on day one |
| Activities led nowhere | By a tester, after a day | By drawing an arrow from each thing to what it is for, before building any |
| The title was taken | On day two, when it was all over the code | By a search of a few minutes |
| Every iPhone crashed on one button | By testers, at night | By asking the real phone once what it answers, before writing a stand-in for it |
| The free test minutes ran out | On day two, when every run was refused | By multiplying minutes by runs, on day one |

None of these needed more skill. They needed the question asked sooner.

### Where to put an answer

Take the first of these that is possible:

1. **Make it impossible.** Nothing but one clock can tell the time, so no test depends on the hour.
2. **Find out before building.** A page, a sum, a bare trial, a search.
3. **Catch it as it is made.** A check that runs on every change.
4. **Make it cheap to turn round.** One place to change it, behind one join.
5. **See it fast and undo it.** For what only real players can show.

### Learn early, decide late

Moving earlier means moving the **learning**, not nailing everything down on day one.

- **A door you can't go back through** (saves that players hold, alone or together, the bundle ID, what you promise about privacy) is worth a real test before you walk through.
- **A door that swings both ways** (numbers, colours, names, order) is decided in a minute and changed when you know more.
- **If waiting costs nothing and tells you more, wait.** Leave a clean join there instead.
- **Trials are thrown away.** Don't test, tidy or generalise what exists to answer one question. What stays gets the full treatment from its first day.
- **Some things can't be known early:** whether strangers come back, how warm phones get after an hour, what a crowd does. For those, be ready to see it quickly.

### Before each piece of work

Six questions, five minutes. They are the same idea, small.

1. What is the player's problem here, and how do we know they have it?
2. Who has solved this well, in games or elsewhere? What did players of those complain about?
3. What must be true for this to work? Which of those are we least sure of?
4. What is the cheapest thing that could show us wrong, before we build?
5. What does it touch: saves, speed, the first ten minutes, people who already play, someone else's system?
6. How will we know it worked, and how would we take it back?

And when something is found late, the last question of every mend: **what is the earliest moment this could have been found?** Put the check there.

## Using the list for your game

At stage 0, go down it with the owner's brief beside you. In the game's folder:

```
python3 tools/path.py problems                          the list, with what is due now
python3 tools/path.py plan PROBLEM "the test"           how you'll find out, the smallest that would tell
python3 tools/path.py settle PROBLEM "the answer"       what you found and what follows
python3 tools/path.py skip PROBLEM "why"                it doesn't apply to this game
python3 tools/path.py add NAME STAGE "the problem"      one of your own. Every kind of game has two or three
```

**Order by how bad it would be times how unsure you are.** The top one gets the next test, whatever else is more fun to build.

Each problem below has the same parts. **Late, it looks like** says how you'd meet it if you did nothing. **Find out early** is from cheap to dear. **Ways to answer it** are choices, not steps. **Still open** is what no early test will tell. Where it says *seen*, it happened in the first game. The rest is ordinary practice that this kit hasn't tested itself.

---

## Is it the right game?

### `fun` We don't know whether the core is fun

- **Late, it looks like:** more content, more polish, and nobody wants a second go.
- **Find out early:** say the main action as "do, get, want again" and see if the last part is honest. Play it on paper or with grey boxes. Give the bare action to the owner's hand for two minutes and see whether they stop. Hold its main choice against [the five tests](#is-this-choice-interesting).
- **Ways to answer it:** make the action itself pleasant (timing, sound, weight). Put a choice in it, so that doing it again is different. Put a surprise after it. Change the action. Two different cores tried for a day each beat one polished for a week. And say beforehand what would make you stop: a core that three honest tries didn't save is a cheap lesson at this point, and only here.
- **Still open:** whether it lasts. See `return`.
- **Settle by stage 2.** *Seen: the trial that was only the feel got the warmest answer of the week.*

### `scope` It grows until it can't be finished

- **Late, it looks like:** many parts at 80%, no build anyone could be given.
- **Find out early:** list what one full round needs and strike out everything else. Build the first of each kind of content and multiply its real cost by how many you want.
- **Ways to answer it:** a list of what the game will not be. Fewer kinds, used in more ways. A fixed date with a changing size, or a fixed size with a changing date, never both fixed. A list for later that nobody works from.
- **Settle by stage 0,** and look again at each stage.

### `taste` The look and feel are settled late, by talking

- **Late, it looks like:** "it feels cheap", round after round, and art made twice. Or silence that nobody chose: sound and vibration are half of how it feels, and the AI can't judge either.
- **Find out early:** put something in front of the eye or the hand before anything is built in that style. What exactly depends on the question: [how to settle taste](#settling-taste-cheaply).
- **Ways to answer it:** collect what the owner loves and ask what about each. Many rough options at first, few real ones at the end. Compare without saying how each was made, when the method could sway them. One finished corner of the game as the standard for the rest. Hire or license a style that already works.
- **Beware:** choosing something the phone can't run. Know the limits before you show it.
- **Settle by stage 2.** *Seen: the picture that won lost to another once both moved on a phone.*

### `need` We build what was said and not what was meant

- **Late, it looks like:** exactly what was asked for, and the owner is disappointed.
- **Find out early:** say back in one sentence what a player is missing, and offer one answer they didn't name. [The need behind it](#the-need-behind-it).
- **Ways to answer it:** ask for the moment and not the feature: "when would you want this?" Show the smallest version within the hour. Keep their words beside your reading.
- **Every piece of work, from stage 0.** *Seen: a plan that built the owner's examples one by one was sent back.*

### `audience` Nobody else wants it

- **Late, it looks like:** a finished game, and silence.
- **Find out early:** tell five people who play such games one sentence and one picture, and ask what they think they'd do in it. Look at what the nearest three games are praised and cursed for in their reviews. Search for the title in the stores, as a web address and as a trademark. Put up one page with a picture and a place to leave an address, and see whether anyone does.
- **Ways to answer it:** a clearer promise. A narrower player. A different picture. Decide that it is for a few people, which is a good answer if it is said.
- **Still open:** what strangers do with a store page. This kit has no experience of that.
- **Title by stage 0, the promise by stage 5.** *Seen: the title was taken.*

## Will people get it and stay?

### `first-minutes` They leave before it starts

- **Late, it looks like:** testers say it's nice and don't open it again.
- **Find out early:** write minute by minute what a newcomer does, sees and gets in the first five. Gaps show on paper. Then time it.
- **Ways to answer it:** begin in the middle of doing something. Give the best toy first. Let them change something that stays. Move accounts, settings and names to later. Cut the introduction.
- **On paper by stage 1, measured by stage 4.** *Seen: nothing to do after thirty seconds.*

### `clear` They can't tell what to do, what happened, or why not

- **Late, it looks like:** "is it broken?", and words added to explain it.
- **Find out early:** [go through it by reading](#read-it-before-anyone-plays-it), thing by thing. Cover all words and ask what each thing looks like it does. Walk one errand as somebody new. Write every "no" the game can say, with where to go instead.
- **Ways to answer it:** change the thing before adding words. One touch, one meaning, everywhere. Show what can be done when it can be done. Undo in place of "are you sure?". One pattern for back, close, choose and undo on every page. Check that what the words promise is still true, because the game changes under them.
- **Rules by stage 2, a check that every touch is answered from stage 3, a stranger by stage 4.** *Seen, more than anything else.*

### `sprawl` It was clear with ten things, and isn't with two hundred

- **Late, it looks like:** a menu nobody reads to the end, seven tabs, touching the wrong thing because everything stands close.
- **Find out early:** fill every list, page and place with ten times what you have now, and look at it. A test can do that.
- **Ways to answer it:** one way to sort and choose, the same on every page. Show what fits here and now, and put the rest a step away. A limit on how much there can be. Merge kinds. Take something out for each thing that goes in.
- **One pattern by stage 3, tried full by stage 6.** *Seen: the bag and the list of friends were both designed again once they filled up.*

### `interrupted` Life gets in the way

- **Late, it looks like:** answering a message throws them out of what they were doing, or they come back after a month and don't know what to do.
- **Find out early:** in the middle of each thing a player can do: lock the phone, take a call, lose the network, close the app, come back after a minute, an hour, a month.
- **Ways to answer it:** save on the way out and return to the same spot. Short rounds. A line that says where they were. Nothing important that only happens while they look.
- **By stage 3, and again with each new part.** *Seen: two minutes away ended a trip and closed the page.*

### `return` There is no reason to come back

- **Late, it looks like:** everything seen on day two, or players faster than you can make things.
- **Find out early:** choose [what lasting means here](#first-what-should-lasting-mean-here). Then divide: hours of making for each minute of play. If it is more than you have, the answer must be a system and not more content. Draw what feeds what, before building.
- **Ways to answer it:** parts that act on each other. Skill that grows. Things players make. Other people. A story with a question open. Chance within rules. Or be short and end well, which is an honest choice.
- **Still open:** whether they come back. Only later days tell.
- **Which of these it is by stage 0, on paper by stage 3, measured in stage 6.** *Seen: "pointless after a day".*

### `reward` Doing things doesn't feel worth it

- **Late, it looks like:** players do a thing once, get something they can't use, and stop. Or they keep going for the prize and no longer like the play.
- **Find out early:** one line for each thing a player does: what they get, when, what it lets them do next, and whether they'd do it without the prize.
- **Ways to answer it:** a new thing to do, something to use, a change that stays, a surprise, an answer from somebody. Or mend the doing itself and give no prize. [All of it](#rewards).
- **On paper by stage 3, seen in play by stage 6.** *Seen: activities testers found charming, and pointless after a day.*

### `update` An update spoils it for the people already playing

- **Late, it looks like:** "where did my things go?", two friends on different versions who can't meet, a change of numbers that punishes those who played most.
- **Find out early:** before a change, open real saves from each earlier build and ask what those players lose, see twice, or get all at once.
- **Ways to answer it:** add and don't take away. Give credit for what they've done already. Bring new things to old players one at a time as well. Say in the game when a newer version is ready. Tell them what changed, in a few lines.
- **From the first tester, stage 5.** *Seen: the owner had to ask whether a new plan would take away what players had.*

### `balance` Too hard, too easy, or stuck

- **Late, it looks like:** a dead end in month two, one move that beats all others, a pile of something with no use.
- **Find out early:** a table of what comes in and goes out for each hour of play. A script that plays by the rules alone, as soon as a loop repeats.
- **Ways to answer it:** [Double a number or halve it](#is-it-the-number-or-the-structure), and change the structure if the best move stays the same. All numbers in one file. Several ways to get anything needed. Limits that press gently. Let the player set the difficulty. Accept what is lopsided if it's fun and harms nobody.
- **Numbers apart from code by stage 3, the script by stage 6.** *Seen: stories that stood still for months.*

### `everyone` Some people can't play it

- **Late, it looks like:** words cut off on small phones, a tablet turned the wrong way, dizziness, colours that can't be told apart, English in every picture. Or somebody who is hurt by a joke, a name or a sad turn they weren't warned of.
- **Find out early:** decide the smallest screen, the largest words, and which languages. Try the camera on someone who gets motion sick.
- **Ways to answer it:** sizes in one file, tested on every page. Shape as well as colour. Nothing told by sound alone. Slow movement as the usual. Words kept apart from pictures and code, even with one language. Left hand as well as right. Ask before telling something heavy, and leave living cultures to those they belong to.
- **Decided by stage 1, checked from stage 3.** *Seen: fast camera moves made the owner dizzy.*

## Will it hold?

### `one-way` A choice that everything rests on was made without noticing

- **Late, it looks like:** "we'd have to rewrite it to add that".
- **Find out early:** name them now: alone or together, turns or real time, flat or 3D, how the phone is held, which devices and stores, which engine, whose services, what is saved and where, how a player is known. For each, ask what changes if the answer turns round in three months.
- **Ways to answer it:** decide, after a test of the riskiest part. Or keep the other way open, if that costs little. Playing together is the dearest to add later: if it's possible at all, keep the rules apart from the picture and make them repeat exactly. One maker's services are free and quick, and tie you to that maker: put them behind one file, and give each player an ID of your own from the first build, so that they can be moved.
- **Settle by stage 0.**

### `speed` Too slow or too warm on a real device

- **Late, it looks like:** fine for five minutes, stutters after fifteen, and the art has to be made again. Or twenty seconds of loading, memory that only grows, a battery empty by lunch.
- **Find out early:** the heaviest scene you can fake, on the oldest phone you support, before art is made. Boxes will do.
- **Ways to answer it:** a [budget](#four-ideas-that-carry-the-rest) shared out from the start, with a check that counts. Fewer, richer things. Steady at a lower rate instead of wavering at a high one. Measure before making anything lighter.
- **Still open:** many kinds of phones, after an hour, in summer.
- **Settle by stage 2, prove in stage 7.** *Seen: plants were blamed, and shadows were most of it.*

### `loss` Players lose what they made

- **Late, it looks like:** one angry message, and you can't give it back.
- **Find out early:** list how a save can go wrong and do each on purpose: ended halfway, full phone, older build, damaged file, two devices.
- **Ways to answer it:** the template does it, see [saves](#saves-the-one-thing-that-must-not-break). For a game of short rounds you may keep only scores and settings, and need much less.
- **Settle before the first tester, stage 3.** *Seen: "is my progress saved?" on day one.*

### `breakage` A change here breaks something there

- **Late, it looks like:** fear of touching old code, each change slower than the last, and testers finding what worked last week.
- **Find out early:** before a change, name what else reads the same thing. Join unfinished pieces in a throwaway branch.
- **Ways to answer it:** few joins, each written down. Rules that run without a screen. Tests of what was promised, run on every change in minutes. Small changes. Split a file when a second person needs it. A tidy hour each week, small and never mixed with new work. Engine and tools fixed to one version, and moved up on purpose.
- **From stage 1.** *Seen: most faults sat between two parts that were each right.*

### `repeat` It happens sometimes and nobody can show it

- **Late, it looks like:** "it did it again", and tests that pass on the second try.
- **Find out early:** run the same thing twice and compare.
- **Ways to answer it:** one clock, one source of chance, a fixed step in tests. Keep the seed with every report. Record touches and play them back. A way to start the game at any point, in any state, for you and for testers.
- **From the first line of code, because it's hard to add later. The template has it.** *Seen.*

### `content` Making things is slow, or they don't match

- **Late, it looks like:** the tenth place takes as long as the first, and looks like another game.
- **Find out early:** take one of each kind the whole way, from idea to phone, and time it.
- **Ways to answer it:** content as data, with a check that every line is complete. A page that says how things are drawn, with one finished example. Tools for whatever is made more than ten times. Fewer kinds. Bought or generated art, with its licence written down on the day it arrives, in `docs/CREDITS.md`. Tell a story's facts in one place, or two characters will disagree.
- **One of each by stage 3, tools before stage 6.**

### `outside` Somebody else's system behaves differently than we think

- **Late, it looks like:** works in every test, fails on real phones.
- **Find out early:** ask the real thing once and write down exactly what it said. Then make your stand-in say that.
- **Ways to answer it:** one file that talks to it, and nothing else does. Expect nothing, late, twice and the wrong type. The game goes on without it. Do without it altogether.
- **A trial before you design around it, by stage 3 for anything the core needs.** *Seen: a crash on every iPhone.*

### `people` Other players: empty rooms, cheating, unkindness

- **Late, it looks like:** nobody online to play with, or somebody who spoils it.
- **Find out early:** two real devices on two networks, sending one number to each other, before any game rests on it. Count how many must be online at once for it to be fun.
- **Ways to answer it:** friends only. Not at the same time: ghosts, visits, turns. Stand-ins played by the computer. One side that decides what happened. Set phrases in place of free writing. Report and block, which stores ask for when people can write.
- **Skip it if the game is for one. Otherwise stage 0 to choose, stage 2 to try.**

## Can we get it out and keep going?

### `pay` It can't pay for itself

- **Late, it looks like:** a shop bolted onto a game that wasn't made for one, or costs that go on with nothing coming in.
- **Find out early:** write what each month costs with nobody, a hundred and a hundred thousand players. Then one sentence on how it earns, or that it won't.
- **Ways to answer it:** a price. A free part and a paid one. Looks for sale and never advantage. A gift to the world, with the costs kept near nothing: no servers of your own.
- **Still open:** what anybody will pay. This kit knows nothing about it.
- **The choice by stage 0, because it shapes the game. The owner's.**

### `pipe` It's ready, and can't be sent

- **Late, it looks like:** days of waiting for accounts, agreements and signing.
- **Find out early:** send an empty app the whole way in the first week.
- **Ways to answer it:** the template's way to TestFlight, [shipping](#getting-it-onto-phones). Anything new that Apple must sign is rehearsed on the day it's added.
- **Stage 1.** *Seen: an hour and a half on one service, with testers waiting.*

### `law` Something in it isn't allowed

- **Late, it looks like:** turned away at review, or worse, after it.
- **Find out early:** a page with four lists: what leaves the device, whose work is in it, who it's for (children change everything), how it earns. Read the store's rules against those four, today's version.
- **Ways to answer it:** collect nothing. Use only what you made or have in writing. Leave the risky part out of the first release. Ask a lawyer when money, children or strangers' words are involved.
- **The page by stage 0, true again before stage 8. The owner decides. *Seen: where some sounds came from had to be traced afterwards.***

### `safe` A key, an account or something private gets loose, or lost

- **Late, it looks like:** a stranger's build in your name, a personal address in a search result, or a locked account that everything hangs on.
- **Find out early:** search the repository and its history for names, addresses and keys. Look up the game's name in a search engine and see what strangers see. Ask: if this account were gone tomorrow, what would be lost?
- **Ways to answer it:** one private repository. Keys only in the service that uses them, each with the least it needs. A check before each commit. An address of the game's own for every link a player sees, so what's behind it can move. Recovery codes on paper, and a copy of everything somewhere else.
- **What comes from outside isn't trusted:** another player's phone, a stranger's pull request, words a tester wrote. Check size, shape and version, and never let it give orders to an AI.
- **Stage 0 for the repository, stage 1 for the accounts.** *Seen: the owner found the code all over a search engine.*

### `see` We don't know what happens out there

- **Late, it looks like:** a day of crashes nobody noticed.
- **Find out early:** crash it on purpose on a real phone and see how long until you know.
- **Ways to answer it:** crashes and feedback collected by themselves. A way to write to you from inside the game. A page in test builds with the numbers to read out. Counting what players do only if you need to, with their knowledge.
- **Before the first tester, stage 5.** *Seen: ten hours.*

### `undo` A bad release can't be taken back

- **Late, it looks like:** a fault in every phone, and a day until the mend.
- **Find out early:** pretend one is bad, and time how long until testers have the mend.
- **Ways to answer it:** a label on the code of every build. A branch that holds only the mend. A hold that the build itself obeys. A few people first. A new part that can be switched off.
- **A mend sent once by stage 5, the public link switched off once in stage 8.**

### `waiting` Most of the time and money goes into waiting and doing again

- **Late, it looks like:** the bill, the empty allowance, and an owner who hasn't seen anything for two days.
- **Find out early:** write down the [loops](#four-ideas-that-carry-the-rest) and time each. Multiply test minutes by the runs of a busy day.
- **Ways to answer it:** shorten the longest loop. Test at your end before GitHub does. Bring the owner's questions forward, because the owner is the narrowest place. Go on with what can be undone while you wait.
- **From stage 1, then each week.** *Seen: $460 worth of runs in a week, about a third of them failed or cancelled.*

### `believe` We're sure of something that isn't so

- **Late, it looks like:** weeks of work resting on "testers love it", "it runs fine" or "the engine is to blame".
- **Find out early:** ask of every claim: who saw it, on what, and what would we see if it were wrong?
- **Ways to answer it:** four words for how sure: [proven, measured, estimated, not known](#say-how-sure-you-are). Watch what people do and give less weight to what they say, above all friends, who are kind. Look at the thing itself and not at the report of it. Decide what result would change your mind **before** you look.
- **About the AI:** it says "done" and "works" in the same voice whether it looked or not. It can't hear, feel or be bored. Its forecasts of how looks would turn out were wrong for two out of four. Ask it for the picture, the number, or what it didn't try.
- **From stage 0, always.**

### `memory` What we knew is forgotten, or a guess becomes law

- **Late, it looks like:** the same question asked twice, and "we can't change that" with nobody knowing why.
- **Find out early:** give a fresh session only the repository, and ask what comes next and why.
- **Ways to answer it:** one place for each fact. Every choice with its reason, whose it was and what would open it again. The next step written before stopping. See [working](#how-the-work-is-done).
- **From stage 0.** *Seen: another account drew its own thin version of the notes.*

---

## Problems of your kind of game

Add the two or three that your genre is known to die of. Some to start from:

| Kind | Often dies of | An early test |
| --- | --- | --- |
| Action, reflex | Touch that feels late | Film the finger and the screen, count frames |
| Puzzle | Levels run out, or one trick solves all | Solve and count levels by script before drawing any |
| Story | Writing that costs a week and is read in a minute | One full scene, read aloud, timed |
| Building, care | Everything done, nothing to do with it | The arrows: what is each thing for? |
| Strategy, cards | One best way to win | A thousand games by script |
| Live, together | Nobody there | How many must be online at once? |
| Played for months | Growth that runs away | A year by script |

---

# The path, from idea to public beta

Nine stages. Each has a **gate**: a few things that must be true before the next stage leans on it. In a game made from the kit, `python3 tools/path.py` keeps track, and every gate is closed with its proof.

The stages exist to settle [the problems every game meets](#the-problems-every-game-meets) early. If one of them would be settled sooner or cheaper by another order, change the order.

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
- **What kind of game it is, and the two or three feelings it's for.** Every later part has to serve one. [Questions](#first-what-kind-of-game-is-it).
- **The feeling,** as a short run of moments, such as: notice something, touch it, a lovely view, a surprise.
- **Three pillars.** Every later idea must serve one.
- **What it will not be.** Name the usual parts of the genre you are leaving out. This list saves more work than the pillars.
- **Two or three loved games or films, and one to avoid.** Ask what about each. "The nostalgia of A with the exploring of B" is an answer you can design from.

Then answer the **opening decisions**, each with your recommendation, in one message: 1. flat or 3D, and does the view move? 2. the two or three verbs the player does most, 3. what the player is on the screen (a hand, a character, a thing), 4. real time, game time or turns, 5. alone, or with others, and if others then live or not, 6. how the phone is held, with one hand or two, 7. how small the first release is, 8. how it earns, or that it doesn't.

Say in the brief [what lasting means here](#first-what-should-lasting-mean-here), and what the game will never do to keep people.

Then go down [the problems](#using-the-list-for-your-game) with `python3 tools/path.py problems`. For each: the test that will tell, the answer you already have, or why it doesn't apply. Add the two or three this kind of game dies of. Choose the worst and least sure one to test first, even if that means a trial before stage 1.

**Why.** Eight questions answered in one sitting gave enough to start on the same evening. The time to pay for a wrong answer to 5 and 6 is now: playing together and the way the phone is held touch every part.

**Gate**
- `brief-agreed` The owner has read the page and said yes, or changed it.
- `opening-decisions` All eight have an answer in `docs/DECISIONS.md`, each marked as the owner's or the AI's.
- `problems-sorted` Every problem has a test planned, an answer, or a reason why it doesn't apply, and you can say which comes first.

## 1. Pipe

**Do, beside stages 0 and 2.** Get the template's placeholder through the whole way, from a change to a phone. The steps are in [4-shipping.md](#getting-it-onto-phones).

**Why first.** The slow parts belong to Apple and the owner: an agreement, a key, a record for the app. Every one is a wait. An empty game that arrives also proves that signing, version numbers and saving work, before there is anything to lose. And from here on every question can be asked on a real phone.

**Gate**
- `checks-green` A pull request ran the checks on GitHub and passed.
- `main-locked` Main takes only pull requests with green checks.
- `on-a-phone` The placeholder was installed from TestFlight on the owner's phone. Write down the build number.

## 2. Look and feel

Two separate questions. A look can be judged in a picture. A feel can't.

**Do, look.** Find out what the owner wants to look at before anything is made in that style. How depends on what is open: [settling taste cheaply](#settling-taste-cheaply). Whatever the way, it ends the same: the finalists run live **on the phone**, inside the drawing limits, and only that choice counts.

**Do, feel.** Build the one action the player will do most, and the camera, as a bare trial with nothing around it. Give it weight: it answers at once, moves, sounds and settles. Let the owner play with it for two minutes, say nothing, and ask what they expected to happen.

**Then write it down:** `docs/DESIGN.md` gets the look in words somebody else could draw from, and `docs/PROMISES.md` gets the drawing budget that look needs.

**Why.** In the first game the picture that won the knockout was beaten by another as soon as both ran live. The "washed out" look everyone blamed on the engine was models, light and one bug. And the first playable was turned down over its camera, which nobody had tried by itself.

**Gate**
- `look-chosen` Chosen from things running on a phone, with what it beat and why.
- `look-affordable` A number from a real phone: frames a second in the heaviest scene you can fake, with room to spare.
- `feel-chosen` The owner has used the main action and the camera by hand and wants to keep them.

## 3. First playable

**Do, on paper first.** The reward table and the arrows from [why people keep playing](#find-out-early), [a review by reading](#read-it-before-anyone-plays-it), and each common choice against [the five tests](#is-this-choice-interesting).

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

**Do.** Read [why people keep playing](#why-people-keep-playing). Look for what people liked **unasked** and build on that. Before adding, answer for each new thing: Does it lead somewhere? Does it change something already there? What does it cost the screen, the frame and the player's head? Which pillar, and which of the feelings? Prefer the third use of a thing that exists to a new thing.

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

Write down what leaves the phone, and make the privacy page say exactly that. Go through `docs/CREDITS.md`: every licence that asks to be named is shown in the game, the engine's first.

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
| Why does this fall flat? | [Is it a good design?](#is-it-a-good-design) |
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

1. Find the cause first. Look for a bug: it was partly one, both times. With a rule, ask whether [the rule is wrong or how it's presented](#is-the-rule-wrong-or-how-its-presented).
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

**Who tries what.** Someone in your team's own group gets every build at once. To see what the public sees, open the public link on a second Apple account or phone. One phone holds one version at a time.

**Getting people there.** One page on the game's own address: the best picture, one sentence, one button. Before the link is on, the button collects addresses, which makes you the keeper of people's data: say what it's for, use it for nothing else, and give every message a way out. Pictures come from the real game, taken again when the game has changed. Send the link to the waiting list in parts, so the first fault meets fifty people and not all of them. How well any of this brings players, this kit doesn't know.

**Links last longer than you think.** An invitation someone kept points where it pointed that day. Every link a player can see goes through the game's own address from the first build.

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
| `python3 tools/path.py problems` | What could go wrong, how we'll find out, what we know by now. Kept in `docs/path-log.json` | With each test, and looked at each week |
| `docs/LATER.md` | Ideas kept for later, in the owner's words | When one comes |
| `docs/CREDITS.md` | Whose work is in the game, under which licence | The day it is added |
| `docs/TESTERS.md` | What people said, and what came of it | With each report |

- **One home for each fact.** Everything else links there. Two copies disagree within a day.
- **Short beats complete.** What nobody reads in the first five minutes might as well not be written. History lives in Git.
- **Links to chats and AI pages die** when the account changes. Copy into the repository anything the game depends on.
- **Test the handover.** Give a fresh session only the repository and ask what comes next. If it needs more than five files or gets it wrong, mend the files.

## One session's day

1. `python3 tools/path.py` and `docs/NOW.md`. Look at open pull requests.
2. **Write the plan before building,** in the pull request or in `NOW.md`: the owner's words, the need, what we're least sure of and how we'll find out, what was decided, the steps. Half a page. The [six questions](#before-each-piece-of-work) are the short form. Small mends need none.
3. Work on a branch. Run the tests you touched as you go, and all of them once before you push. That costs nothing. GitHub's do.
4. **Save part-way,** at least each time a step is done and before anything long. Unfinished code on a branch is fine. An allowance can run out in the middle of a sentence.
5. Mark the pull request ready when it is finished. That is when the full check runs.
6. Before you stop: `NOW.md` says the next step so exactly that somebody else could do it.

## When ideas come faster than they can be built

A good owner sends ten a day. Building each as it comes gives ten half things. Losing one costs trust.

1. **Answer each the same day:** now, after this, later, or no and why. A fault people meet comes before any idea.
2. **"Later" is a list** in `docs/LATER.md`, in the owner's words, with the day. Nobody starts from it without a yes.
3. **Look for the one behind several.** Five wishes about the bag were one problem: choosing from many things.
4. **Every so often, go through all of it together:** what has the same cause, what is still true, what did we promise and forget?
5. **Say what an idea pushes out.** "This in the next build means that isn't." Then the owner chooses.

## Changing the AI

Another account, or another maker's AI, should be able to carry on tomorrow. It will if the reasons are in the repository as well as the results. Pages, pictures and chats that live with one AI aren't there for the next, and it won't tell you so: it will make a thinner version and sound just as sure. Try the change once, early, when nothing hangs on it.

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

From one game, over five days. Each line changed how somebody works, and most could have been found earlier: [the problems](#the-problems-every-game-meets) say when. **Kept by** says whether the kit enforces it: a *check* stops you, a *gate* asks for proof, a *rule* relies on you.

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

| The bag and the friends list were made for ten things and got many more | Both designed again | Fill every page with ten times as much before calling it done | Rule |
| Answering a message sent the player home and closed the page | Found by going through it part by part, and not by a test | Try being interrupted in the middle of everything | Rule |
| Words said "only the light changes", and by then it changed more | Players told something untrue | Hold every sentence against the game before a build | Rule |
| Faults were looked for by playing only | 36 of 52 reports could have been found by reading first | [A review by reading](#read-it-before-anyone-plays-it) before anything is built | Stage 3 |

## Keeping people

| What happened | What it cost | The rule | Kept by |
| --- | --- | --- | --- |
| 280 things to make, and only 6% used something the player had made | A late rebuild of how crafts connect | Draw the arrows before the second craft | Rule |
| Long evenings met 90 new things on the first one, and had 3 left after the third | The most eager players ran dry first | Plan for a short player and a long one | Gate 6 |
| "When is this finished?", about the activity people liked most | A redesign of something already loved | Show how much is left, in the thing itself | Rule |
| Friends had to be online at the same minute | The owner called it impractical, and it was built again | Design for people who are busy | Rule |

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
| Invitations and pages showed the address of the code | Players' first sight of the game was a repository. Old links point there still | Every link goes through the game's own address from the first build | Rule |
| Another account couldn't open the first one's pages, and drew its own thin version | Trust, and a rebuild of the notes | The repository is the only memory | Rule |
| The owner's yes, wait, no and stop came within one minute | Nothing, because nothing had been started | After "wait", nothing outward until a new go | Rule |

## What worked, so do it again

- **Eight questions with recommendations** on the first evening. Two were changed, the rest stood.
- **Comparing looks without saying how they were made.** It ended an argument about engines in 21 taps.
- **A trial that is only the feel.** The one that followed the first rejection got the warmest answer of the week.
- **Naming the moment of delight** and using its shape again: notice, touch, a lovely view, a surprise.
- **Several small builds a day** at the start. Testers' words arrived while the reasons were still fresh.
- **The automatic player.** Fifty lives in an evening. No tester could have told us about month four.
- **Pretend newcomers with habits:** one skips all words, one touches everything, one is in a hurry. Seven of twelve tripped over the same line.
- **Keeping a save from every build.** Every later change was tried against all of them.
- **Words like "wait" taken at their word.**

## Not known yet

Written before that game reached the store. Nothing here says how to sell a game, earn with it or keep strangers playing, and the ten-minute script had not been tried with a stranger. When a game gets further, add what it taught.

---

# Why people keep playing

Rewards, pace, depth and coming back. Four of [the problems](#the-problems-every-game-meets) meet here: `fun`, `reward`, `return` and `balance`.

They are easy to put off, because the first build needs none of it. That is why they surface late, as "it's lovely, and I stopped". Most can be settled on paper before a line is built, and the rest by a script.

**What is behind this page.** One game, a handful of testers, a few days, and an automatic player that lived for months. It shows where people got bored, stuck or delighted. It doesn't show that strangers stay for months. Where a line is ordinary practice and not something seen, it says *(practice)*.

## First, what should lasting mean here?

Not every game should last. Choose one, and write it in `docs/BRIEF.md`:

| It lasts because | People come back for | You have to keep making |
| --- | --- | --- |
| It ends well | The end. Then they tell a friend | Nothing, once it's done |
| You get better | Skill, a cleaner run | Little. The challenge has to be deep |
| It's never the same twice | What will it be this time? | Rules that combine, and lots of testing |
| It becomes yours | What they've built or raised | New things that work with the old ones |
| People you like are there | Each other | Reasons to meet, and care for behaviour |
| The story goes on | What happens next | Chapters, for ever. The dearest |

**The sum to do on day one:** hours of making for each minute of play, times how long you promise. If it's more than you have, choose another row or promise less.

## The three lengths

Something has to pay off at each length, or there is a hole where people leave.

| Length | The question | Write down |
| --- | --- | --- |
| **A moment**, seconds | Is doing it nice, with no prize? | The one action, and what makes it feel good |
| **A sitting**, minutes to an hour | Did I get somewhere? | What is finished when they put it down, and what is left half open |
| **The long run**, weeks or a hundred rounds | Is it still going somewhere? | What is different on day 2, 7 and 30, or in round 2, 10 and 50 |

Test the moment by hand, the sitting with one person, the long run with a script. A strong moment can carry a weak long run for days. Nothing carries a weak moment.

## Rewards

**What can a reward be?** Look at which of these you use. Most first versions lean on two.

- **A new thing to do.** The strongest, because it makes more play.
- **Something you can use,** in more than one place.
- **A change you can see** that stays.
- **Someone's answer.** A character, a friend, the world itself notices.
- **Knowing more:** a secret, a page filled in, the next bit of story.
- **A surprise.**
- **Something to show.**
- **The doing itself.** If this is missing, the others are wages.

**The table to make before building.** One line for each thing a player can do:

| They do | They get | At once or later | What it lets them do next | Would they do it without the prize? |
| --- | --- | --- | --- | --- |

- An empty "next" is a dead end. In the first game testers found exactly those, and called them pointless after a day.
- A "no" in the last column means mend the doing before raising the prize. A bigger prize hides a dull action for a while and then stops working.
- The same reward in every line means it will feel flat, however large.

**Rules that held up**

- **Answer at once, in proportion.** A small sound for a small thing. Keep the big moment for something big.
- **Certain and surprising, both.** A sure way to get anything needed, and now and then something nobody expected. If luck decides, put a floor under it: after so many tries it comes.
- **Say how much is left,** in the thing itself where you can. "When is this finished?" was the first question about the activity people loved most.
- **Let them see the next thing** before they can have it, as a shape, with what it takes. Not all of them, only the next.
- **Don't pay for what they enjoy already.** A prize can turn play into work. *(practice)*

**Decide early what you won't do,** and why. Streaks that punish a missed day, countdowns, paid chance, energy that runs out, guilt from a character who waited: they raise numbers and cost goodwill, some are against store rules or the law in places, and children play. Whatever you choose, let the owner choose it knowingly, on day one. *(practice, and the first game left all of them out)*

## Depth: more from what's there

Adding a thing gives one evening. Adding a **connection** gives something to every thing it touches.

- **Draw the arrows.** Every material, place, person and tool, with an arrow to each thing it is used for. No arrow out: a dead end. One arrow in and one out: thin. It is quick on paper and shows more than any list.
- **Count the layers.** Of all the things a player can make or win, how many go into something else? There it was 6% of 280 before anybody counted, though each looked fine alone.
- **Few bases, many uses.** The third use of something known beats a new thing with one. It costs less to make, to draw and to learn.
- **Stop at three steps** from what you find to what you want, unless making is the whole game. Longer chains feel like work.
- **Let work done now save work later.** Something the player set up should go on helping.
- **Keep the loved part by hand, let the dull part go away.** Ask of each chore: do they like it the tenth time? If not, let the game take it over once they've earned that.

**When people love something, don't make ten more of it.** Give that one thing a small mechanism of its own: a choice with a result, techniques that open by doing it, something from elsewhere it needs, something elsewhere that needs it. Leave alone the activities nobody mentions.

How to find what they love: listen for what is said **unasked**, and look at what they do when nothing asks them to.

## Pace: when each thing arrives

Building order and meeting order are different things. Everything can be in the build. The player meets it one at a time.

1. **Each new thing follows from something they just did,** not from the calendar.
2. **One queue decides.** If several could come, the first in line does, and the rest wait for a pause. Without this, each part announces itself and they arrive together.
3. **The next tool comes once the last one has been used.** Always leave a second way in, so that overlooking one locks nothing.
4. **What can be found is never announced.**
5. **Whatever costs more than one short sitting can be begun** and filled bit by bit.
6. **Nothing that players already have gets locked** when you change this later.

**Plan for two players.** One has twenty minutes an evening, the other three hours. One pace can't suit both, and the average suits neither. In the first game, long evenings met 90 new things on the first one and had 3 left after the third, while short evenings were about right. Slowing everything down would have spoiled it for those it suited. The answer was larger projects for the long evenings, in stages, each changing something you can see.

**When one tester says it's too fast,** measure before you change it. They were right, for one kind of player.

## Coming back

- **Leave something open** at the end of a sitting that they'd like to see. Wanting to know beats being told to return.
- **The way back in is short:** what happened, where was I, one thing to do. After a month they've forgotten the controls as well.
- **What does being away cost?** Decide on purpose. For a calm game: nothing. For any game: never what they made.
- **A message from outside the game** only for something a person would want to hear, such as a friend's visit. Each kind can be switched off. Ask for permission when they first do the thing it's about, not at the start.

## Together

If others are part of why it lasts, and only then:

- Is it any good with one friend? With none?
- Must both be there at once? People are busy. Visits, gifts and messages that wait are used more easily than meetings. The first game began with "both online at the same minute", and the owner sent it back.
- What can one give that the other can't get alone, without anyone being stuck for lack of friends?
- Can someone be hurt by it? See `people` in the problems.

## Find out early

| When | What | Costs |
| --- | --- | --- |
| Stage 0 | Which row it lasts by, and the making sum | An hour |
| Stage 2 | The moment, by hand, with no prize | A trial |
| Stage 3 | The reward table, the arrows, the first ten things in the order they are met | An evening, on paper |
| Stage 4 | Where the first sitting ends, and what is left open | One person |
| Stage 6 | [The automatic player](#the-automatic-player), short evenings and long ones, for as long as you promise | A script, then minutes a run |
| Stage 6 | Did anyone come back unasked, and for what? | Patience. Nothing else tells you |

**What the script should print:** new things met in each sitting, the longest stretch without one, what piles up, what was never used, when each stage opened, and the share of players who never got there. It has no taste. It finds holes, never fun.

**Balance** works the same way. Keep all numbers in one file, change one kind at a time, and run the same hundred lives before and after.

---

# Is it a good design?

The rest of the guide says when to test and how to decide. This page is for **why** something is fun or falls flat. It is a page of questions. Take the ones that fit, answer them in writing, and let the answers go into `docs/BRIEF.md`, `docs/DESIGN.md` or a decision.

They come from a longer overview of what well-known designers have said, kept as background (`guide/background/game-design-philosophy.md`). You don't need it to use this page. None of the questions has been tried in a game made with this kit yet.

## First: what kind of game is it?

Most design advice was written for games of challenge or competition. Followed to the letter, it spoils a calm one. So answer this first, and read the rest through it. Many games are two of these: say which one leads.

| It is mainly | People come to | Advice to turn round or leave out |
| --- | --- | --- |
| **Challenge** | Get better, overcome | Little. Most of it was written for you |
| **Contest** | Beat someone, or outwit them | Don't bend the odds in secret |
| **Calm, making, caring** | Rest, shape something, belong | "Put rewards near danger." Put them near curiosity or care. A choice may be about taste, with no right answer |
| **Story** | Find out, feel something | "The best answer must change." A choice may matter for what it says about the player |
| **Party, together** | Laugh with others | "Skill should win." Luck and short rounds let everybody in |
| **Systems, strategy** | Plan, see it unfold | "Keep them guessing." Show nearly everything. The fun is in working out what follows |

## At the start: what should they feel?

1. **Which two or three feelings?** Name them before any feature. For example: tension, wonder, pride in what I made, closeness, cleverness, being at rest, being someone else.
2. **Which one does this new part serve?** If none, it doesn't go in, however good it is. If it hurts one, say which and why that's worth it.
3. **Who isn't it for?**

You only make rules. What people do with them, and what they feel, follows from that. So go backwards: the feeling, then what players would be doing when they feel it, then the rule that makes them do that.

## Is this choice interesting?

For each choice a player makes often. Five yeses is an interesting decision:

1. Would two sensible people choose differently?
2. Do the options differ in kind, and not only in size? 10 or 12 damage is a sum. Slow and strong or quick and weak is a choice.
3. Do they know enough to think, and too little to be sure?
4. Does it matter, and can they see what came of it?
5. Does the best answer change with the situation?

Not everything has to be one. A pleasant action, a choice of colour or a moment of rest is fine as it is. But a choice that pretends to be interesting and isn't, is a fault:

| What you see | What it is | Try |
| --- | --- | --- |
| Everyone does the same | One option beats the rest | A cost, a counter, or a place where it fails |
| A shrug, then a guess | A blind choice | A clue. Show more before you add more |
| "It made no difference" | A false choice | Cut it, or let it change something small they can see |
| A long silence | Too many options, or too exact | Fewer. Or less to work out |
| Experts stop thinking | It's solved | Vary the start. Or change the structure, below |
| They play it safe and are bored | The dull way works best | Make the way that's fun the way that works |

And of every clever system: finish the sentence "the player enjoys this when they...". If you can only say how clever it is, take it out.

## Is failing fair?

Skip this if nobody can fail. Otherwise ask somebody, right after they did:

1. **Why did that happen?**
2. **What will you do differently?**

Both answered: it's fair, however hard. "No idea" means the game didn't tell them. "Nothing, it was luck" means it gave them no say.

Two different things to set: whether somebody can see, hear and work the game, and how hard it is once they can. Never make one stand in for the other.

## Is the rule wrong, or how it's presented?

Ask before you rebuild anything. The same rule can feel like a punishment or a gift, because losing something feels larger than gaining as much.

- Could the player say what the rule is? If not, show it better before you change it.
- Is it told as a loss? Could the same thing honestly be told as a gain?
- If they understood it fully and still disliked it, the rule is wrong.

Presenting it better never means hiding what it costs.

## Is it the number, or the structure?

**Number: double it or halve it.** A change of 5% drowns in the noise. A factor of two shows whether the number matters at all, and which way is right. Then go halfway back. This is for trials. What players already have is changed gently, and never taken away.

**Structure: no number will save it.** An example you can check:

> You dive for treasure. Each dive adds 3 to your bag. Then you roll a die, and on a 1 you lose the bag. You may stop at any time and keep what you have.

With *T* in the bag, one more dive is worth it on average when 5/6 × (T + 3) is more than T, so while T is under 15. The best play is always "stop at 15". Once somebody sees that, there is nothing left to decide. Now turn the number:

| Chance to lose the bag | Always stop at | Dives |
| --- | --- | --- |
| 1 in 12 | 33 | 11 |
| 1 in 6 | 15 | 5 |
| 1 in 3 | 6 | 2 |

The rounds get longer or shorter, and it's solved every time. What helps is another structure: everyone dives at once on **one shared tank of air**, and chooses in secret whether to go on. Now the right answer depends on the others, nobody waits for a turn, and my greed is your problem. One change, three faults mended.

**The sign:** if the best move stays the same rule whatever you do to the number, stop tuning.

## When to ask

| Stage | Which |
| --- | --- |
| 0, brief | What kind, which feelings, who it isn't for |
| 2, look and feel | Does the main action give one of those feelings, with nothing else around it? |
| 3, first playable | Each common choice against the five tests. Is the best move always the same? |
| 4, first ten minutes | Fairness, after every failure you watch |
| 6, depth | Every new part: which feeling? Number or structure? Rule or presentation? |
