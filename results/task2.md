# Task 2: find the races

## real

4 programs. Known true races: 32. Items labelled `no race`: 0.

| System | Reports `race` | confirmed | refuted | not yet labelled | Reports `unknown` | True races: claimed `race` | left `unknown` | missed | (missed, but one line reported) | No-race items: correct | unknown | wrong | Cost ($) | Time (min) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| g | 0 | 0 | 0 | 0 | 1059 | 0 | 16 | 16 | 10 | 0 | 0 | 0 | 0.00 | 28.5 |
| a | 18 | 13 | 0 | 5 | 3 | 13 | 1 | 18 | 0 | 0 | 0 | 0 | 4.12 | 12.5 |
| ga | 20 | 16 | 0 | 4 | 919 | 14 | 4 | 14 | 9 | 0 | 0 | 0 | 42.68 | 329.3 |
| ga2 | 17 | 12 | 0 | 5 | 614 | 12 | 4 | 16 | 6 | 0 | 0 | 0 | 29.70 | 289.5 |
| ga3 | 10 | 9 | 0 | 1 | 111 | 10 | 5 | 17 | 7 | 0 | 0 | 0 | 5.29 | 136.9 |
| agc | 18 | 13 | 0 | 5 | 116 | 13 | 2 | 17 | 2 | 0 | 0 | 0 | 5.60 | 125.2 |

| Program | True races | g: race / unknown reports; true races claimed / unknown / missed | a: race / unknown reports; true races claimed / unknown / missed | ga: race / unknown reports; true races claimed / unknown / missed | ga2: race / unknown reports; true races claimed / unknown / missed | ga3: race / unknown reports; true races claimed / unknown / missed | agc: race / unknown reports; true races claimed / unknown / missed |
|---|---|---|---|---|---|---|---|
| ag | 3 | 0 / 243; 0 / 3 / 0 | 3 / 0; 3 / 0 / 0 | 2 / 229; 2 / 1 / 0 | 2 / 83; 2 / 1 / 0 | 3 / 18; 3 / 0 / 0 | 3 / 18; 3 / 0 / 0 |
| axel | 5 | 0 / 371; 0 / 4 / 1 | 4 / 0; 4 / 0 / 1 | 8 / 361; 4 / 1 / 0 | 8 / 361; 4 / 1 / 0 | 5 / 37; 4 / 1 / 0 | 4 / 37; 4 / 1 / 0 |
| pigz | 3 | 0 / 357; 0 / 2 / 1 | 5 / 3; 1 / 1 / 1 | 0 / 252; 0 / 2 / 1 | 1 / 133; 1 / 1 / 1 | 0 / 22; 0 / 2 / 1 | 5 / 28; 1 / 1 / 1 |
| wrk | 21 | 0 / 88; 0 / 7 / 14 | 6 / 0; 5 / 0 / 16 | 10 / 77; 8 / 0 / 13 | 6 / 37; 5 / 1 / 15 | 2 / 34; 3 / 2 / 16 | 6 / 33; 5 / 0 / 16 |

## sctbench

31 programs. Known true races: 33. Items labelled `no race`: 0.

| System | Reports `race` | confirmed | refuted | not yet labelled | Reports `unknown` | True races: claimed `race` | left `unknown` | missed | (missed, but one line reported) | No-race items: correct | unknown | wrong | Cost ($) | Time (min) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| g | 0 | 0 | 0 | 0 | 54 | 0 | 29 | 4 | 0 | 0 | 0 | 0 | 0.00 | 0.7 |
| a | 30 | 30 | 0 | 0 | 2 | 29 | 0 | 4 | 1 | 0 | 0 | 0 | 4.45 | 17.9 |
| ga | 32 | 27 | 0 | 5 | 15 | 27 | 2 | 4 | 0 | 0 | 0 | 0 | 1.64 | 10.3 |
| ga2 | 32 | 27 | 0 | 5 | 14 | 27 | 2 | 4 | 0 | 0 | 0 | 0 | 3.60 | 45.4 |
| ga3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0.00 | 0.0 |
| agc | 30 | 30 | 0 | 0 | 19 | 29 | 2 | 2 | 0 | 0 | 0 | 0 | 6.17 | 29.8 |

108 items still need a hand label: see results/task2-to-label.json.
