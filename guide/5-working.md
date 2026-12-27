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
2. **Write the plan before building,** in the pull request or in `NOW.md`: the owner's words, the need, what we're least sure of and how we'll find out, what was decided, the steps. Half a page. The [six questions](0-problems.md#before-each-piece-of-work) are the short form. Small mends need none.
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
