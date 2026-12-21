#!/bin/sh
# Sets up the environment of the port, in `ext/` (not versioned):
#
#   ext/atmos       the compiler, built with `make`
#   ext/env-sdl     the SDL environment of Atmos (window, loop, events, time,
#                   test mode), named by `main.cfg` (`env`), which
#                   `atmos main` reads
#   ext/box2d       Box2D v3, its sources, which the environment `box2d/`
#                   compiles (`cc.src`) the first time a program uses it
#   ext/SNKRX       the original, the reference and the source of assets
#
# System packages (Ubuntu 24.04), installed once:
#
#   apt-get install libsdl2-dev libsdl2-image-dev libsdl2-ttf-dev \
#                   libsdl2-mixer-dev love xvfb xauth
#
# (In a container without man pages, the package `love` fails to
# configure: `touch /usr/share/man/man6/love-11.5.6.gz` and
# `dpkg --configure -a` fix it.)

set -e
cd "$(dirname "$0")/.."
mkdir -p ext

# the compiler, at a commit: the port follows the rules of `pin` of
# 98ad03a (see doc/compiler.md, 9), and its files are closed modules
# (`val x = import "x.atm"`, lang 8507724, atmos-lang#169/#172), as
# those of env-sdl on its branch `import-mod` (6592ee8, not yet merged
# on its main); a name is declared once in a block and its inner
# blocks (56abc1b, atmos-lang#178/#179); the main of lang and of env-sdl
# are their lang-next since atmos#205; the events of lang a18129be (no
# `emit @:task`); `pub` is the running task (lang 2bbc8ab6, atmos#229);
# the migration of lang MIGRATE.md to 6842f5be (2026-12-19)
ATMOS_REV=81a8ec0d  # branch index of ia-atmos/lang
ENVSDL_REV=934dd39  # branch index of ia-atmos/env-sdl
BOX2D_REV=v3.1.1
SNKRX_REV=6b93a64

if [ ! -d ext/atmos ]; then
    git clone -q https://github.com/ia-atmos/lang ext/atmos
fi
(cd ext/atmos && git fetch -q origin && git checkout -q "$ATMOS_REV" && make -s)

if [ ! -d ext/env-sdl ]; then
    git clone -q https://github.com/ia-atmos/env-sdl ext/env-sdl
fi
(cd ext/env-sdl && git fetch -q origin && git checkout -q "$ENVSDL_REV")

if [ ! -d ext/box2d ]; then
    git clone -q --depth 1 -b "$BOX2D_REV" https://github.com/erincatto/box2d ext/box2d
fi

if [ ! -d ext/SNKRX ]; then
    git clone -q https://github.com/a327ex/SNKRX ext/SNKRX
fi
(cd ext/SNKRX && git checkout -q "$SNKRX_REV")

echo "ok: ext/atmos/atmos ext/env-sdl ext/box2d ext/SNKRX"
