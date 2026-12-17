# Lines of code

Counted with `tools/count.py` (no blank lines, no comments), on
2026-12-17. The history of these numbers is in `case-study.md`.

| Part | Lines | Tokens |
|------|------:|-------:|
| the original, `*.lua` of the game (`ext/SNKRX`) | 10381 | 134827 |
| the port, `src/*.atm` | 10526 | 104136 |
| of which `src/data.atm` (the tables of the game) | 2372 | 16899 |
| the engine in Atmos, `eng/*.atm` | 918 | 7236 |
| the engine in C, `eng/*.h` | 1243 | 12014 |

## The C, by class (PORTS.md, section 6)

Each section of `eng/eng.h`, and each of `phys.h` and `val.h`, names its
class in a comment. Lines without comments:

| Where | Lines | Class |
|-------|------:|-------|
| `eng.h`, header (includes, the window and its state, colors) | 30 | glue of the sections below |
| `eng.h`, TRANSFORMS | 50 | drawing that env-sdl does not offer |
| `eng.h`, CANVASES | 298 | drawing that env-sdl does not offer |
| `eng.h`, SHAPES | 147 | drawing that env-sdl does not offer |
| `eng.h`, FONTS | 150 | binding of a C library (SDL_ttf), and drawing |
| `eng.h`, IMAGES | 54 | binding of a C library (SDL_image), and drawing |
| `eng.h`, SOUNDS | 141 | binding of a C library (SDL_mixer) |
| `eng.h`, DRIVER | 130 | binding of the platform (window, cursor, xdg-open) |
| `eng.h`, `eg_mkdirs` | 10 | a function missing in the standard library |
| `phys.h` | 224 | binding of a C library (Box2D) |
| `val.h` | 9 | glue of values between Atmos and C |
| native lines inside `eng/*.atm` | 101 | the calls of the bindings above |
| native lines inside `src/*.atm` | 0 | |

There is no C for numeric fidelity, for hot pixels, or by design: the
game itself is all Atmos. The files of the game are read and written by
`io` of Atmos (`src/save.atm`); only the directories are made in C.
