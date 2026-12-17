# Fidelity

What the port compares with the original (SNKRX `6b93a64`), how, and
each known difference with its cause.

## The oracle

The original runs with no screen, traced: `tools/bench/run.sh` applies
`tools/bench/original.patch` and `bench.lua` to `ext/SNKRX`, and runs it
with LÖVE on a virtual display (`xvfb-run`). Two scripted runs are kept
with their traces:

- `tst/original/run1.sh` → `run1.txt`: the menu, level 1.
- `tst/original/run2.sh` → `run2.txt`: the same run to 9000 ticks, with
  GO in the shop of level 2, and the events of the game (deaths of the
  seekers, hits of the units, waves).

`tools/compare.py` aligns a trace of the port with one of the original
at the start of a screen and lists the ticks of the first events of
each kind side by side.

LÖVE is not installed in the current container (2026-12-17), so the
traces above are the ones of 2026-11-21; running them again needs the
package `love` (TODO #46).

## No identical run

No scripted run of the port is identical to the original tick by tick,
and none can be: the port does not draw the same random numbers
(`random` of Atmos, not LuaJIT's), and its Box2D is not LÖVE's. The
comparison is by timings, by formulas, and by the author's eye. The
tests of the port (`tst/`) are identical run to run: they check the port
against itself.

## The timings

From `run1` (`doc/study.md`, 9): the first marker of level 1 comes 270
ticks after the arena starts in the port, 272 in the original; its
enemies come 3 ticks earlier, 6 ticks apart in both.

From `run2`, against five seeds of the port (`doc/compiler.md`, "A
longer trace of the original"; the port then had the step of
`step`, now on `main`):

| measure | original | port: median (range) |
|---------|---------:|---------------------:|
| level 1, second wave starts | 1693 | 1464 (1190 to 1764) |
| level 1, cleared | 2450 | 2441 (1427 to 3073) |
| level 1, seekers of the first wave | 8 | 8 (7 to 8) |
| level 1, hits on the sentry | 13 | 18 (16 to 23) |
| level 2, second wave starts | 1400 | 1710 (1464 to 2057) |
| level 2, the sentry dies | 2945 | 2221 (1903 to 2447) |

## Known differences

| # | Difference | Cause |
|---|------------|-------|
| F1 | Every run differs from the original's after its first random draw | the random numbers of Atmos are not LuaJIT's |
| F2 | Contacts and positions differ by fractions of a pixel | the Box2D of the port is not LÖVE's |
| F3 | In level 2 the sentry dies earlier in the port (2182 with 15 seeds, after the fixes of TODO #26, against 2945) | in part found and fixed (friction, the spin and the velocity of a push); left: Box2D 3 applies the restitution after the friction, and the original is one run (TODO #26) |
| F4 | A wait in real time, a tween of the interface and the run timer end at their durations, not a tick past them | relaxed by the author's decision (`doc/relaxed.md`, R1 to R3) |
| F5 | Random durations are whole microseconds | relaxed (`doc/relaxed.md`, R4) |
| F6 | The dash of a headbutter ends in the contact with a unit, not at the next step | the dash awaits `:Headbutted` (2026-12-17); closer to the original, where the contact clears the flag that the dash tests |
| F7 | What the port leaves out (Steam, and the rest of the list) | `doc/case-study.md`, "What was ported" |
