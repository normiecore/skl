# Is it a good design?

The rest of the guide says when to test and how to decide. This page is for **why** something is fun or falls flat. It is a page of questions. Take the ones that fit, answer them in writing, and let the answers go into `docs/BRIEF.md`, `docs/DESIGN.md` or a decision.

They come from a longer overview of what well-known designers have said, kept as [background](background/game-design-philosophy.md). You don't need it to use this page. None of the questions has been tried in a game made with this kit yet.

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
