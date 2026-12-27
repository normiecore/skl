# What went wrong, and what stops it now

From one game, over five days. Each line changed how somebody works, and most could have been found earlier: [the problems](0-problems.md) say when. **Kept by** says whether the kit enforces it: a *check* stops you, a *gate* asks for proof, a *rule* relies on you.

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
| Faults were looked for by playing only | 36 of 52 reports could have been found by reading first | [A review by reading](2-deciding.md#read-it-before-anyone-plays-it) before anything is built | Stage 3 |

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
