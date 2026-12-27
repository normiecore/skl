# The problems every game meets

Read this first. It is the middle of the kit, and the rest serves it: the [path](1-path.md) says when, [deciding](2-deciding.md) and [engineering](3-engineering.md) say how.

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
- **Find out early:** say the main action as "do, get, want again" and see if the last part is honest. Play it on paper or with grey boxes. Give the bare action to the owner's hand for two minutes and see whether they stop. Hold its main choice against [the five tests](8-design.md#is-this-choice-interesting).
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
- **Find out early:** put something in front of the eye or the hand before anything is built in that style. What exactly depends on the question: [how to settle taste](2-deciding.md#settling-taste-cheaply).
- **Ways to answer it:** collect what the owner loves and ask what about each. Many rough options at first, few real ones at the end. Compare without saying how each was made, when the method could sway them. One finished corner of the game as the standard for the rest. Hire or license a style that already works.
- **Beware:** choosing something the phone can't run. Know the limits before you show it.
- **Settle by stage 2.** *Seen: the picture that won lost to another once both moved on a phone.*

### `need` We build what was said and not what was meant

- **Late, it looks like:** exactly what was asked for, and the owner is disappointed.
- **Find out early:** say back in one sentence what a player is missing, and offer one answer they didn't name. [The need behind it](2-deciding.md#the-need-behind-it).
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
- **Find out early:** [go through it by reading](2-deciding.md#read-it-before-anyone-plays-it), thing by thing. Cover all words and ask what each thing looks like it does. Walk one errand as somebody new. Write every "no" the game can say, with where to go instead.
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
- **Find out early:** choose [what lasting means here](7-lasting.md#first-what-should-lasting-mean-here). Then divide: hours of making for each minute of play. If it is more than you have, the answer must be a system and not more content. Draw what feeds what, before building.
- **Ways to answer it:** parts that act on each other. Skill that grows. Things players make. Other people. A story with a question open. Chance within rules. Or be short and end well, which is an honest choice.
- **Still open:** whether they come back. Only later days tell.
- **Which of these it is by stage 0, on paper by stage 3, measured in stage 6.** *Seen: "pointless after a day".*

### `reward` Doing things doesn't feel worth it

- **Late, it looks like:** players do a thing once, get something they can't use, and stop. Or they keep going for the prize and no longer like the play.
- **Find out early:** one line for each thing a player does: what they get, when, what it lets them do next, and whether they'd do it without the prize.
- **Ways to answer it:** a new thing to do, something to use, a change that stays, a surprise, an answer from somebody. Or mend the doing itself and give no prize. [All of it](7-lasting.md#rewards).
- **On paper by stage 3, seen in play by stage 6.** *Seen: activities testers found charming, and pointless after a day.*

### `update` An update spoils it for the people already playing

- **Late, it looks like:** "where did my things go?", two friends on different versions who can't meet, a change of numbers that punishes those who played most.
- **Find out early:** before a change, open real saves from each earlier build and ask what those players lose, see twice, or get all at once.
- **Ways to answer it:** add and don't take away. Give credit for what they've done already. Bring new things to old players one at a time as well. Say in the game when a newer version is ready. Tell them what changed, in a few lines.
- **From the first tester, stage 5.** *Seen: the owner had to ask whether a new plan would take away what players had.*

### `balance` Too hard, too easy, or stuck

- **Late, it looks like:** a dead end in month two, one move that beats all others, a pile of something with no use.
- **Find out early:** a table of what comes in and goes out for each hour of play. A script that plays by the rules alone, as soon as a loop repeats.
- **Ways to answer it:** [Double a number or halve it](8-design.md#is-it-the-number-or-the-structure), and change the structure if the best move stays the same. All numbers in one file. Several ways to get anything needed. Limits that press gently. Let the player set the difficulty. Accept what is lopsided if it's fun and harms nobody.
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
- **Ways to answer it:** a [budget](3-engineering.md#four-ideas-that-carry-the-rest) shared out from the start, with a check that counts. Fewer, richer things. Steady at a lower rate instead of wavering at a high one. Measure before making anything lighter.
- **Still open:** many kinds of phones, after an hour, in summer.
- **Settle by stage 2, prove in stage 7.** *Seen: plants were blamed, and shadows were most of it.*

### `loss` Players lose what they made

- **Late, it looks like:** one angry message, and you can't give it back.
- **Find out early:** list how a save can go wrong and do each on purpose: ended halfway, full phone, older build, damaged file, two devices.
- **Ways to answer it:** the template does it, see [saves](3-engineering.md#saves-the-one-thing-that-must-not-break). For a game of short rounds you may keep only scores and settings, and need much less.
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
- **Ways to answer it:** the template's way to TestFlight, [shipping](4-shipping.md). Anything new that Apple must sign is rehearsed on the day it's added.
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
- **Find out early:** write down the [loops](3-engineering.md#four-ideas-that-carry-the-rest) and time each. Multiply test minutes by the runs of a busy day.
- **Ways to answer it:** shorten the longest loop. Test at your end before GitHub does. Bring the owner's questions forward, because the owner is the narrowest place. Go on with what can be undone while you wait.
- **From stage 1, then each week.** *Seen: $460 worth of runs in a week, about a third of them failed or cancelled.*

### `believe` We're sure of something that isn't so

- **Late, it looks like:** weeks of work resting on "testers love it", "it runs fine" or "the engine is to blame".
- **Find out early:** ask of every claim: who saw it, on what, and what would we see if it were wrong?
- **Ways to answer it:** four words for how sure: [proven, measured, estimated, not known](2-deciding.md#say-how-sure-you-are). Watch what people do and give less weight to what they say, above all friends, who are kind. Look at the thing itself and not at the report of it. Decide what result would change your mind **before** you look.
- **About the AI:** it says "done" and "works" in the same voice whether it looked or not. It can't hear, feel or be bored. Its forecasts of how looks would turn out were wrong for two out of four. Ask it for the picture, the number, or what it didn't try.
- **From stage 0, always.**

### `memory` What we knew is forgotten, or a guess becomes law

- **Late, it looks like:** the same question asked twice, and "we can't change that" with nobody knowing why.
- **Find out early:** give a fresh session only the repository, and ask what comes next and why.
- **Ways to answer it:** one place for each fact. Every choice with its reason, whose it was and what would open it again. The next step written before stopping. See [working](5-working.md).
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
