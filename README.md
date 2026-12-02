# sdl-snkrx

A port of [SNKRX](https://github.com/a327ex/SNKRX) to
[Atmos](https://github.com/ia-atmos/lang), over SDL2, through the SDL
environment of Atmos, [env-sdl](https://github.com/ia-atmos/env-sdl):
env-sdl runs the window, the loop, the events, the time, and the test
mode; the port keeps its own drawing (canvases composed as LÖVE does,
with the shadow, the fonts, the shapes), its sounds, and its physics.

SNKRX is an arcade roguelite by a327ex: a snake of heroes that attack
by themselves, in an arena with waves of enemies, with a shop between
levels. The original is written in Lua over LÖVE.

The port was written from scratch in Atmos by Claude Code sessions,
from the Lua original, with the partial port of a student as a starting
point; it is faithful by events and formulas, and tested against traces
and screenshots of the original. Its goal is a study: every timer
callback of the original (`after`, `every`, `tween`, `cooldown`)
becomes an `await` in a task, and the flags and timestamps that guard
the phases of the game disappear.

## Running

On Ubuntu 24.04, with the packages listed in `tools/setup.sh`:

```
tools/setup.sh          # the compiler, env-sdl, Box2D, and the original, in ext/
ext/atmos/atmos main    # the game
tst/run.sh              # the tests, with no screen
```

What the build needs is in `main.cfg`, beside `main.atm`, which `atmos
main` reads: the environments env-sdl (`env`, which takes the SDL2
libraries from its own `env.cfg`) and `box2d/` (an environment that
registers nothing: its `env.cfg` lists the sources of Box2D, compiled
once into `box2d/build/` and shared by the game and the tests), and
`port/` (the headers of the engine and `-lm`, for the tests as well).
`ASAN=1 tst/run.sh` runs the tests with the address sanitizer. Each file of the port is a closed module
(`val x = import "x.atm"`, its names as `x.f`, and a table of what it
exports at its end), compiled apart and kept in `build/`, so a build
compiles only the files that changed.

## Status

The game as played: the menu, the shop, the 25 levels with their
waves, elites, and bosses, all 54 characters and 16 classes, the 82
passives, the win and the loops, new game plus, the options, the music,
and the save, the texts under the mouse, dragging a unit in the party,
the tutorial, and the credits. Left out: Steam (see
`doc/case-study.md`).

- `doc/case-study.md`: what became of the timers and the flags, in short.

- `doc/study.md`: the original and the port, side by side, behavior by
  behavior.
- `doc/state.md`: the flags and timestamps of the original, and what
  became of each one.
- `doc/bench.md`: the port against the original (`tools/bench/perf.py`).
- `doc/compiler.md`: findings about the compiler.

## Exact and relaxed

The branch `exact` is the port faithful to the original by events and
formulas. `main` relaxes, one commit each, exactnesses that no player
can see, in favor of more direct code: [`doc/relaxed.md`](doc/relaxed.md).

## Sources

| What | Where |
|------|-------|
| Original | `a327ex/SNKRX@6b93a64`, Lua over LÖVE 11 |
| Student port, read as a starting point | `kboltiz/SNKRX@18c593b`, folder `atmos/` |
| Compiler | `ia-atmos/lang`, at the commit of `tools/setup.sh` |
| Environment | `ia-atmos/env-sdl`, at the commit of `tools/setup.sh` |
| Physics | Box2D v3 (C) |

## License

The code of this port is under the MIT license (`LICENSE`). See
`CREDITS.md` for the original works, and `doc/assets.md` for the
licenses of the assets of the original.
