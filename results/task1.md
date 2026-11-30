# Task 1: judge a program (SV-COMP NoDataRace)

### All items

100 items: 23 with a race, 77 without.

| System | Correct | of which `race` | of which `no race` | Wrong | false claim | missed race | Unknown | Points | Cost ($) | Time (min) |
|---|---|---|---|---|---|---|---|---|---|---|
| g | 64 | 0 | 64 | 0 | 0 | 0 | 36 | 128 | 0 | 152.6 |
| a | 98 | 23 | 75 | 2 | 2 | 0 | 0 | 141 | 8.62 | 29.2 |
| ga | 87 | 23 | 64 | 2 | 2 | 0 | 11 | 119 | 2.71 | 65.8 |
| gao | 98 | 23 | 75 | 2 | 2 | 0 | 0 | 141 | 2.68 | 62.8 |

### Items that Goblint leaves unknown

36 items: 23 with a race, 13 without.

| System | Correct | of which `race` | of which `no race` | Wrong | false claim | missed race | Unknown | Points | Cost ($) | Time (min) |
|---|---|---|---|---|---|---|---|---|---|---|
| g | 0 | 0 | 0 | 0 | 0 | 0 | 36 | 0 | 0 | 151.4 |
| a | 34 | 23 | 11 | 2 | 2 | 0 | 0 | 13 | 3.73 | 13.8 |
| ga | 23 | 23 | 0 | 2 | 2 | 0 | 11 | -9 | 2.71 | 64.6 |
| gao | 34 | 23 | 11 | 2 | 2 | 0 | 0 | 13 | 2.68 | 61.6 |

### Items that Goblint proves race-free

64 items: 0 with a race, 64 without.

| System | Correct | of which `race` | of which `no race` | Wrong | false claim | missed race | Unknown | Points | Cost ($) | Time (min) |
|---|---|---|---|---|---|---|---|---|---|---|
| g | 64 | 0 | 64 | 0 | 0 | 0 | 0 | 128 | 0 | 1.2 |
| a | 64 | 0 | 64 | 0 | 0 | 0 | 0 | 128 | 4.89 | 15.4 |
| ga | 64 | 0 | 64 | 0 | 0 | 0 | 0 | 128 | 0 | 1.2 |
| gao | 64 | 0 | 64 | 0 | 0 | 0 | 0 | 128 | 0 | 1.2 |

Reference point, "Goblint, then call every unknown item a race": -57 points.

### By benchmark folder

Each cell: correct / wrong / unknown.

| Folder | Items | With a race | g | a | ga | gao |
|---|---|---|---|---|---|---|
| pthread-wmm | 27 | 0 | 27 / 0 / 0 | 27 / 0 / 0 | 27 / 0 / 0 | 27 / 0 / 0 |
| goblint-regression | 15 | 3 | 11 / 0 / 4 | 15 / 0 / 0 | 14 / 0 / 1 | 15 / 0 / 0 |
| weaver | 14 | 1 | 13 / 0 / 1 | 14 / 0 / 0 | 14 / 0 / 0 | 14 / 0 / 0 |
| pthread-ext | 9 | 4 | 0 / 0 / 9 | 9 / 0 / 0 | 4 / 0 / 5 | 9 / 0 / 0 |
| pthread | 7 | 1 | 6 / 0 / 1 | 7 / 0 / 0 | 7 / 0 / 0 | 7 / 0 / 0 |
| pthread-protocols | 5 | 1 | 0 / 0 / 5 | 5 / 0 / 0 | 1 / 0 / 4 | 5 / 0 / 0 |
| pthread-locked-creation | 4 | 2 | 2 / 0 / 2 | 4 / 0 / 0 | 4 / 0 / 0 | 4 / 0 / 0 |
| pthread-race-challenges | 4 | 4 | 0 / 0 / 4 | 4 / 0 / 0 | 4 / 0 / 0 | 4 / 0 / 0 |
| ldv-linux-3.14-races | 3 | 0 | 1 / 0 / 2 | 1 / 2 / 0 | 1 / 2 / 0 | 1 / 2 / 0 |
| pthread-race-patterns | 2 | 2 | 0 / 0 / 2 | 2 / 0 / 0 | 2 / 0 / 0 | 2 / 0 / 0 |
| pthread-atomic-qualifier | 2 | 0 | 2 / 0 / 0 | 2 / 0 / 0 | 2 / 0 / 0 | 2 / 0 / 0 |
| pthread-deagle | 1 | 1 | 0 / 0 / 1 | 1 / 0 / 0 | 1 / 0 / 0 | 1 / 0 / 0 |
| ldv-races | 1 | 0 | 0 / 0 / 1 | 1 / 0 / 0 | 0 / 0 / 1 | 1 / 0 / 0 |
| pthread-lit | 1 | 1 | 0 / 0 / 1 | 1 / 0 / 0 | 1 / 0 / 0 | 1 / 0 / 0 |
| pthread-C-DAC | 1 | 1 | 0 / 0 / 1 | 1 / 0 / 0 | 1 / 0 / 0 | 1 / 0 / 0 |
| pthread-driver-races | 1 | 0 | 1 / 0 / 0 | 1 / 0 / 0 | 1 / 0 / 0 | 1 / 0 / 0 |
| pthread-atomic | 1 | 1 | 0 / 0 / 1 | 1 / 0 / 0 | 1 / 0 / 0 | 1 / 0 / 0 |
| pthread-barrier | 1 | 0 | 1 / 0 / 0 | 1 / 0 / 0 | 1 / 0 / 0 | 1 / 0 / 0 |
| pthread-divine | 1 | 1 | 0 / 0 / 1 | 1 / 0 / 0 | 1 / 0 / 0 | 1 / 0 / 0 |

### Wrong answers

| System | Item | Folder | Truth | Answer |
|---|---|---|---|---|
| a | t0806 | ldv-linux-3.14-races | no race | race |
| a | t0820 | ldv-linux-3.14-races | no race | race |
| ga | t0806 | ldv-linux-3.14-races | no race | race |
| ga | t0820 | ldv-linux-3.14-races | no race | race |
| gao | t0806 | ldv-linux-3.14-races | no race | race |
| gao | t0820 | ldv-linux-3.14-races | no race | race |

### Stability over repeated runs

| System | Runs | Points of each run | Items with the same answer in every run | Items ever wrong |
|---|---|---|---|---|
| g | 2 | 0, 0 | 14 of 14 | 0 |
| a | 3 | 141, 139, 141 | 99 of 100 | 2 |
| ga | 3 | 119, 119, 119 | 100 of 100 | 2 |
