# What we promise, and what proves it

A promise has a number or a plain yes or no, and a check. Say how it was proven: on a phone, measured on a computer, estimated. A line with no check gets one or goes.

| Promise | Check | Last proven, on which build |
| --- | --- | --- |
| A saved game opens in every later build | `save_test`, with a save from each build in `game/tests/saves` | |
| A damaged or newer save is never written over | `save_test` | |
| Every touch gets an answer | `stranger_test` | |
| Every page fits the smallest and largest phone, with the largest words | `fits_test` | |
| The same test goes the same way every time | `scripts/test.py --twice` | |
| The finished app opens | `scripts/try-in-simulator.sh`, in every build | |
| 60 frames a second in the heaviest scene | A person, 20 minutes on a phone, "How it runs" | |
| No pause over 100 ms in play | The same reading | |
| What leaves the phone is what the privacy page says | Read both, before each build that changes either | |
