#!/bin/sh
# Builds and runs the game (or another program) with the Atmos compiler.
#
#   ./run.sh                  the game
#   ./run.sh -o out main.atm  only builds
#
# Needs `tools/setup.sh` first. The assets come from the checkout of the
# original in `ext/SNKRX` (or SNKRX_DIR). The test mode is that of env-sdl
# (SDL_ATM_FRAMES, SDL_ATM_KEYS, SDL_ATM_MOUSE, SDL_ATM_SHOT, ...).

ROOT=$(cd "$(dirname "$0")" && pwd)
export ATMOS_HOME="$ROOT/ext/atmos"
export ATMOS_CFLAGS="${ATMOS_CFLAGS:--O2} -I$ROOT -I$ROOT/ext/box2d/include"
export ATMOS_LDFLAGS="$ROOT/ext/box2d/build/libbox2d.a -lm"
# the environment env-sdl, given to the compiler; its build (the SDL2
# libraries, through pkg-config) is in its `env.cfg`
ENV="$ROOT/ext/env-sdl/"
[ $# -eq 0 ] && set -- main.atm
cd "$ROOT" && exec "$ROOT/ext/atmos/atmos" --env="$ENV" "$@"
