#!/bin/sh
# Makes a dSYM for every core in Cores/, so a crash report names the core's
# functions rather than bare addresses. Archives only (the "Core Symbols"
# build phase). The cores come without debug info: names, no line numbers,
# and only those a core was built to keep.
set -e
find "$SRCROOT/Cores" -path '*/tvos-arm64/*.framework/*_libretro_tvos' -type f -print0 |
  xargs -0 -n 1 -P 4 sh -c \
    'dsymutil "$2" -o "$1/$(basename "$2").framework.dSYM" 2>/dev/null' _ "$DWARF_DSYM_FOLDER_PATH"
