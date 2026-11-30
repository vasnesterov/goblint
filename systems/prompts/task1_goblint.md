
## Goblint
You also have the static analyser Goblint. It is sound: when it reports no race, there is none (under the
assumptions it prints). It is often imprecise: many of its warnings are false alarms.

Goblint has already been run on this program with its SV-COMP configurations (levels 0 to 5, rising precision,
tried in order for up to {goblint_minutes} minutes). None of them proved the program race-free. This is the
output of level {level}, the most precise one that finished:

```
{goblint_output}
```

Use the warnings as leads: for each warned memory location, check in the code whether the listed accesses can
really be concurrent.

You can run Goblint again with other settings:

    ./goblint level=<0-5> [key=value ...] [key+=value ...]

for example `./goblint level=5 ana.base.privatization=mutex-meet-tid ana.activated+=apron`. It prints the
result, the race summary and the warnings. `./goblint options <regex>` lists Goblint's options that match a
regular expression, with their descriptions. Each run is limited to {run_seconds} seconds. Only settings that
change precision are accepted (keys starting with: {allowed}); list-valued keys take `+=` only.

{rule}
