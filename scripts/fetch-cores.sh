#!/bin/sh
# Builds the libretro cores the app plays games locally with (#55), for the
# Apple TV and the simulator, each into Cores/<core>_libretro_tvos.xcframework:
# a framework per platform holding just the core and its Info.plist, as the
# App Store takes no bare libraries in an app. The xcframeworks are in git
# and the app embeds them as it does any framework; run this again only to
# change a core: `scripts/fetch-cores.sh snes9x fceumm` builds just those.
#
# Each core is built from its source at a pinned commit, the one whose save
# states RomM web's EmulatorJS player also reads and writes: states are
# shared with the web through RomM, and a core only loads states as old as
# its own format or older. (libretro's own tvOS builds are only published as
# "latest", and its snes9x moved its state format past EmulatorJS's in 2026.)
set -eu
cd "$(dirname "$0")/.."
root=$(pwd)
mkdir -p Cores
stage=$(mktemp -d)
only=" $* "

# Whether to build the core `name`: all of them, or the ones named.
wanted() {
  [ "$only" = "  " ] || case $only in *" $1 "*) ;; *) return 1 ;; esac
}

# Linker flags for the largest cores, to keep the app under the App Store's
# 200 MB (#473): it encrypts a library's __TEXT, which then no longer
# compresses. Only libretro's functions exported, so the linker drops what
# nothing uses (these export everything otherwise); constants and strings
# moved out of __TEXT. Their other functions' names stay as local symbols,
# for crash reports: don't strip them (they compress well).
smaller() {
  case $1 in
    same_cdi | fbneo | mame2003_plus | puae)
      echo "-Wl,-dead_strip -Wl,-exported_symbol,_retro_* -Wno-unused-command-line-argument" \
        "-Wl,-rename_section,__TEXT,__const,__DATA_CONST,__const" \
        "-Wl,-rename_section,__TEXT,__cstring,__DATA_CONST,__cstring" ;;
  esac
}

# A core built from its source at a pinned commit, with its libretro
# makefile (`dir/makefile`), for the Apple TV (appletvos) or the simulator
# (appletvsimulator), into `out`; `extra` compiler flags the makefile's
# tvOS target misses, if any, and `args` for make (which machine of
# several the source builds); `patch`, if any, runs in the source first.
build() {
  name=$1
  repo=$2
  commit=$3
  dir=$4
  makefile=$5
  sdkname=$6
  out=$7
  extra=${8:-}
  args=${9:-}
  patch=${10:-}
  wanted "$name" || return 0
  sdk=$(xcrun --sdk "$sdkname" --show-sdk-path)
  target=arm64-apple-tvos26.0
  [ "$sdkname" = appletvsimulator ] && target="$target-simulator"
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  echo "Building ${name} for ${sdkname}…"
  git -C "$tmp" init -q
  git -C "$tmp" fetch -q --depth 1 "$repo" "$commit"
  git -C "$tmp" checkout -q FETCH_HEAD
  # Its submodules, if it has any (PicoDrive's CPU cores and sound chips).
  # Not fatal: some cores list one that no longer resolves (Mupen64Plus's
  # paraLLEl RSP's gnulib), which their build never uses.
  git -C "$tmp" submodule update -q --init --recursive \
    || echo "warning: not every submodule of ${name} could be fetched" >&2
  [ -z "$patch" ] || (cd "$tmp" && eval "$patch")
  flags="-target $target -isysroot $sdk $extra $(smaller "$name")"
  make -s -C "$tmp/$dir" -f "$makefile" platform=tvos-arm64 IOSSDK="$sdk" -j8 $args \
    CC="xcrun -sdk $sdkname clang $flags" CXX="xcrun -sdk $sdkname clang++ $flags" >"$tmp/build.log" 2>&1 \
    || { tail -20 "$tmp/build.log" >&2; exit 1; }
  mkdir -p "$out"
  mv -f "$tmp/$dir/${name}_libretro_tvos.dylib" "$out/"
  rm -rf "$tmp"
  trap - EXIT
}

# Philips CD-i's, a MAME with only its driver, which MAME's own build system
# makes (minutes, and python3): its makefile's tvOS compiler swapped for the
# SDK's and target's, and scripts/patches/same_cdi.patch put in: each game
# started anew (it kept the last one's state, so a second never started, and
# froze after one that failed), its own pacing off as it asks MAME for (the
# option was taken for the program's name), longer paths, and its zlib for
# tvOS.
same_cdi_build() {
  sdkname=$1
  out=$2
  wanted same_cdi || return 0
  sdk=$(xcrun --sdk "$sdkname" --show-sdk-path)
  target=arm64-apple-tvos26.0
  [ "$sdkname" = appletvsimulator ] && target="$target-simulator"
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  echo "Building same_cdi for ${sdkname}…"
  git -C "$tmp" init -q
  git -C "$tmp" fetch -q --depth 1 https://github.com/EmulatorJS/same_cdi.git 810a5e33b5290b3dacb5e7ed442d292934d4473a
  git -C "$tmp" checkout -q FETCH_HEAD
  git -C "$tmp" apply "$root/scripts/patches/same_cdi.patch"
  flags=$(smaller same_cdi)
  sed -i '' "/platform),tvos-arm64/,/^endif/{s|cc -arch arm64 .*|clang -target $target -isysroot $sdk $flags|;s|c++ -arch arm64 .*|clang++ -target $target -isysroot $sdk $flags|;}" \
    "$tmp/Makefile.libretro"
  make -C "$tmp" -f Makefile.libretro platform=tvos-arm64 VERBOSE= -j8 >"$tmp/build.log" 2>&1 \
    || { grep -A5 "error:" "$tmp/build.log" | head -40 >&2; tail -5 "$tmp/build.log" >&2; exit 1; }
  mkdir -p "$out"
  mv -f "$tmp/mess_libretro_tvos.dylib" "$out/same_cdi_libretro_tvos.dylib"
  rm -rf "$tmp"
  trap - EXIT
}

# A core built with CMake (`build` for a makefile's): from its source at a
# pinned commit, configured with `options` (the platform's included, for
# the Apple TV or the simulator), built as `target`, into `out` as
# <name>_libretro_tvos.dylib. Its submodules all, or only those in
# `submodules`; `patch`, if any, runs in the source first.
cmake_build() {
  name=$1
  repo=$2
  commit=$3
  sdkname=$4
  out=$5
  target=$6
  options=$7
  patch=${8:-}
  submodules=${9:-}
  wanted "$name" || return 0
  command -v cmake >/dev/null || { echo "cmake is needed (brew install cmake)" >&2; exit 1; }
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  echo "Building ${name} for ${sdkname}…"
  git -C "$tmp" init -q
  git -C "$tmp" fetch -q --depth 1 "$repo" "$commit"
  git -C "$tmp" checkout -q FETCH_HEAD
  # shellcheck disable=SC2086
  git -C "$tmp" submodule update -q --init --recursive --depth 1 -- $submodules
  [ -n "$patch" ] && (cd "$tmp" && eval "$patch")
  # The options as the shell reads them (quotes keep a list of flags one).
  eval "set -- $options"
  { cmake -S "$tmp" -B "$tmp/build" -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release "$@" \
    && cmake --build "$tmp/build" -j8 --target "$target"; } >"$tmp/build.log" 2>&1 \
    || { tail -20 "$tmp/build.log" >&2; exit 1; }
  mkdir -p "$out"
  mv -f "$(find "$tmp/build" -name "${name}_libretro.dylib" | head -1)" "$out/${name}_libretro_tvos.dylib"
  rm -rf "$tmp"
  trap - EXIT
}

# CMake's own tvOS platform, for the Apple TV or the simulator.
tvos_cmake() {
  echo "-DCMAKE_SYSTEM_NAME=tvOS -DCMAKE_OSX_SYSROOT=$1 -DCMAKE_OSX_ARCHITECTURES=arm64 -DCMAKE_OSX_DEPLOYMENT_TARGET=26.0"
}

# PPSSPP's prebuilt ffmpeg for the Apple TV (the tvos folder of the
# submodule, not its every platform's), and the data files it looks for
# in the system folder (Cores/PPSSPP, which the app ships and copies
# there): its fonts, tables and game fixes.
ppsspp_ffmpeg() {
  git -C ffmpeg init -q
  git -C ffmpeg fetch -q --depth 1 --filter=blob:none https://github.com/hrydgard/ppsspp-ffmpeg.git "$(git rev-parse HEAD:ffmpeg)"
  git -C ffmpeg sparse-checkout set tvos
  git -C ffmpeg checkout -q FETCH_HEAD
  ppsspp_data
}

# PPSSPP's ffmpeg for the simulator, which has no prebuilt one: built from
# the submodule's source (not its platforms' prebuilts) with its own
# options, where the build looks for the Apple TV's. Without it, a game's
# videos (an intro after the logos) never play and it waits on black.
ppsspp_ffmpeg_simulator() {
  git -C ffmpeg init -q
  git -C ffmpeg fetch -q --depth 1 --filter=blob:none https://github.com/hrydgard/ppsspp-ffmpeg.git "$(git rev-parse HEAD:ffmpeg)"
  git -C ffmpeg sparse-checkout set --no-cone '/*' '!/Windows*/' '!/android/' '!/ios/' '!/macosx/' '!/linux/' '!/tvos/' \
    '!/symbian/' '!/blackberry/' '!/wiiu/'
  git -C ffmpeg checkout -q FETCH_HEAD
  sim=$(xcrun --sdk appletvsimulator --show-sdk-path)
  (cd ffmpeg && . ./shared_options.sh && PATH=$(pwd)/gas-preprocessor:$PATH && \
    ./configure --prefix=tvos/arm64 --enable-cross-compile --arch=aarch64 --cc="$(xcrun -f clang)" --sysroot="$sim" \
      --extra-cflags="-target arm64-apple-tvos26.0-simulator -D_DARWIN_FEATURE_CLOCK_GETTIME=0" $CONFIGURE_OPTS \
      --extra-ldflags="-target arm64-apple-tvos26.0-simulator -isysroot $sim" --target-os=darwin --cpu=generic --enable-pic \
    && make -j8 install) >ffmpeg.log 2>&1
}

ppsspp_data() {
  rm -rf "$root/Cores/PPSSPP"
  mkdir -p "$root/Cores/PPSSPP"
  cp -R assets/compat.ini assets/langregion.ini assets/ppge_atlas.zim assets/ppge_atlas.meta \
    assets/flash0 assets/vfpu "$root/Cores/PPSSPP/"
}

# Each core at the commit RomM web's EmulatorJS cores were built from (or,
# for snes9x, one whose save states match theirs), so states load both ways.
cores() {
  sdkname=$1
  out=$2
  # SNES (non-commercial licence). Save states in snes9x's format 12.
  build snes9x https://github.com/snes9xgit/snes9x.git 8dc2d19ce32e9037134c2a115b02432c861a17d9 libretro Makefile "$sdkname" "$out"
  # NES and Famicom (GPL-2.0).
  build fceumm https://github.com/libretro/libretro-fceumm.git 3544ff567ecc417c170641587083b976739ef9db . Makefile.libretro "$sdkname" "$out"
  # Game Boy and Game Boy Color (GPL-2.0).
  build gambatte https://github.com/libretro/gambatte-libretro.git 811b1f7a56c16f8588caada36d7a3f9a56cb16d4 . Makefile.libretro "$sdkname" "$out"
  # Game Boy Advance (MPL-2.0).
  build mgba https://github.com/libretro/mgba.git c9bbf28b091c4c104485092279c7a6b114b2e8ff . Makefile.libretro "$sdkname" "$out" \
    -DHAVE_LOCALE
  # Mega Drive/Genesis, Master System and Game Gear (non-commercial licence).
  build genesis_plus_gx https://github.com/libretro/Genesis-Plus-GX.git def3a7c0e413ef35a7d9d4430e5c9c9a5698b4fe . Makefile.libretro "$sdkname" "$out"
  # PlayStation (GPL-2.0). No JIT on tvOS: its interpreter. The DualShock's
  # small motor is on by its byte's bit 0, as on the console: the core only
  # took 01, and Crash Bandicoot: Warped sends FF (#428).
  build pcsx_rearmed https://github.com/libretro/pcsx_rearmed.git 6365a756c02d25c76bf90c78e42316b46f876c49 . Makefile.libretro "$sdkname" "$out" "" "" \
    "sed -i '' 's/pad->Vib\[0\] = (pad->Vib\[0\] == 1) ? 1 : 0;/pad->Vib[0] \&= 1;/' libpcsxcore/plugins.c && grep -q 'Vib\[0\] &= 1;' libpcsxcore/plugins.c"
  # These from EmulatorJS's own forks (their cores' core.json names the
  # repo), at the last commit before its June 2025 builds.
  # Nintendo 64 (GPL-2.0), drawing with OpenGL ES 3 (GLideN64); its
  # cached interpreter, as tvOS has no JIT. Its libpng wants the classic
  # Mac OS fp.h (shims/fp.h is math.h), its zlib fdopen as for MAME below.
  # Patched to tell the app which paks a game uses, and to start each game
  # with its own, not the last one's (#440).
  build mupen64plus_next https://github.com/EmulatorJS/mupen64plus-libretro-nx.git c35e55e87cbaa4cfc8355d8f91ceaa2beb212e9d . Makefile "$sdkname" "$out" \
    "-I$PWD/scripts/shims -Dfdopen=fdopen" "" 'git apply "$root/scripts/patches/mupen64plus_next.patch"'
  # Nintendo DS (GPL-3.0); FreeBIOS without the DS's own BIOS.
  build melonds https://github.com/EmulatorJS/melonDS.git 18a057d372783b42d7e297b8731f3c3d673cdcab . Makefile "$sdkname" "$out"
  # Arcade, MAME 0.78 romsets (non-commercial licence). Its zlib takes
  # tvOS for the classic Mac OS (no fdopen) unless told otherwise.
  build mame2003_plus https://github.com/EmulatorJS/mame2003-plus-libretro.git 3a72dae33dfae65871158f03dbc1e849d74b4060 . Makefile "$sdkname" "$out" \
    -Dfdopen=fdopen
  # Arcade and Neo Geo, FBNeo romsets (non-commercial licence).
  build fbneo https://github.com/EmulatorJS/FBNeo.git dedd04f2de6423970e18a586991f87812034dc4f src/burner/libretro Makefile "$sdkname" "$out"
  # Lighter systems, as EmulatorJS plays them (GPL-2.0 unless noted).
  # Atari 2600.
  build stella2014 https://github.com/EmulatorJS/stella2014-libretro.git 1f578c36382bb5a86a0fe245973fa557f369738b . Makefile "$sdkname" "$out"
  # Atari 5200.
  build a5200 https://github.com/EmulatorJS/a5200.git ad6fa8cebc2698b23d0c60d4c975b4ea3a37e76a . Makefile "$sdkname" "$out"
  # Atari 7800.
  build prosystem https://github.com/EmulatorJS/prosystem-libretro.git f73c953c02e104b384ae842344e4a3f25e5e5067 . Makefile "$sdkname" "$out"
  # Atari Lynx (zlib licence).
  build handy https://github.com/EmulatorJS/libretro-handy.git 266708cbec1e05d23979352f2e9c33346ff6ae9a . Makefile "$sdkname" "$out"
  # Neo Geo Pocket (Color).
  build mednafen_ngp https://github.com/EmulatorJS/beetle-ngp-libretro.git 10f91c135bb27ce23407fbb1fa2f072794da2fd7 . Makefile "$sdkname" "$out"
  # WonderSwan (Color).
  build mednafen_wswan https://github.com/EmulatorJS/beetle-wswan-libretro.git fbc945dc10f2ff730c739509fe414dfb2eb5c6ce . Makefile "$sdkname" "$out"
  # PC Engine / TurboGrafx-16, its CD and SuperGrafx; zlib as for MAME.
  build mednafen_pce https://github.com/EmulatorJS/beetle-pce-libretro.git e1ac90d5a97ad328c51b8b01e68da8af5faa1579 . Makefile "$sdkname" "$out" \
    -Dfdopen=fdopen
  # Virtual Boy: its makefile names it mednafen_vb, RomM beetle_vb.
  if wanted beetle_vb; then
    named=$only
    [ "$only" = "  " ] || only=" mednafen_vb "
    build mednafen_vb https://github.com/EmulatorJS/beetle-vb-libretro.git f94d3e8f285a5ba1d011b224655f113c96a55235 . Makefile "$sdkname" "$out"
    only=$named
    mv -f "$out/mednafen_vb_libretro_tvos.dylib" "$out/beetle_vb_libretro_tvos.dylib"
  fi
  # ColecoVision (GPL-3.0).
  build gearcoleco https://github.com/EmulatorJS/Gearcoleco.git f80af5d6f0f78b0228e060e158e7f2500e0caa6d platforms/libretro Makefile "$sdkname" "$out"
  # Sega 32X (non-commercial licence).
  build picodrive https://github.com/EmulatorJS/picodrive.git 975cdafb613e84e305f87b43e70d1e19df7e60e0 . Makefile.libretro "$sdkname" "$out"
  # These at the last commit before EmulatorJS's June 2025 builds of them
  # (14 June), each from the fork its core.json names. Their zlib takes
  # tvOS for the classic Mac OS too, as MAME's does.
  # Saturn (GPL-2.0).
  build yabause https://github.com/EmulatorJS/yabause.git e24ebfca357bf70732a77a58c14491f13209a1cd yabause/src/libretro Makefile "$sdkname" "$out" \
    -Dfdopen=fdopen
  # 3DO (LGPL, non-commercial: FreeDO's licence).
  build opera https://github.com/EmulatorJS/opera-libretro.git 444994246d4d88d15daaa97176f5f12307c25852 . Makefile "$sdkname" "$out" \
    -Dfdopen=fdopen
  # Atari Jaguar (GPL-3.0).
  build virtualjaguar https://github.com/EmulatorJS/virtualjaguar-libretro.git 2279c72953b1ebdc6b2473be0abf48fe09a0f2a4 . Makefile "$sdkname" "$out"
  # Home computers, played with a keyboard (or the in-game menu's typing).
  # DOS (GPL-2.0). Its reader of pad mappings read a bool it never set, so
  # clang took what follows for unreachable and dropped the end of the loop
  # before it: every game crashed as it loaded.
  build dosbox_pure https://github.com/EmulatorJS/dosbox-pure.git bdabec1651380f3f736eecff8d859090ae822f9b . Makefile "$sdkname" "$out" "" "" \
    "sed -i '' '/INLINE BindDecoder(const/s/KeyCount(0) {/KeyCount(0), IsAnalog(false) {/' dosbox_pure_pad.h && [ \$(grep -c 'KeyCount(0), IsAnalog(false) {' dosbox_pure_pad.h) = 2 ]"
  # Commodore 64, 128, VIC-20, PET and Plus/4 (GPL-2.0): one source, a
  # build per machine. Its sound counts from the clock's last time, which
  # loading a state moves: VIC-20's froze, and PET's and Plus/4's wrote
  # outside their buffer and crashed. It counts from the new time instead.
  for machine in x64sc x64 x128 xvic xpet xplus4; do
    build "vice_$machine" https://github.com/EmulatorJS/vice-libretro.git f27798806c60f024ce25dc9b8478f12b4d1aa0b6 . Makefile "$sdkname" "$out" \
      -Dfdopen=fdopen "EMUTYPE=$machine" \
      "git apply '$root/scripts/patches/vice.patch'"
  done
  # Amiga and CD32 (GPL-2.0). Not stripped (-s), see `smaller`.
  build puae https://github.com/EmulatorJS/libretro-uae.git f1c248602abb58e7c570feec3f59f4677407b252 . Makefile "$sdkname" "$out" \
    -Dfdopen=fdopen "" "sed -i '' '/LDFLAGS += -s\$/d' Makefile && ! grep -q 'LDFLAGS += -s\$' Makefile"
  # Amstrad CPC (GPL-2.0).
  build cap32 https://github.com/EmulatorJS/libretro-cap32.git 310cc579b79b6051b378b192224b325a73437c9b . Makefile "$sdkname" "$out"
  # ZX Spectrum (GPL-3.0).
  build fuse https://github.com/EmulatorJS/fuse-libretro.git 046de567db1f5169154afdad8a13272cd78e57b7 . Makefile.libretro "$sdkname" "$out" \
    -Dfdopen=fdopen
  # PC-FX (GPL-2.0); its zlib as for MAME.
  build mednafen_pcfx https://github.com/EmulatorJS/beetle-pcfx-libretro.git b5170235dd6c93a3ad3827f142036f2c27e354bd . Makefile "$sdkname" "$out" \
    -Dfdopen=fdopen
  # Doom (GPL-2.0). Its prboom.wad is Cores/prboom's, which the app ships
  # and copies to the system folder.
  build prboom https://github.com/EmulatorJS/libretro-prboom.git dfdad4867b85f07455db9afb7f3ec2fcb014937b . Makefile "$sdkname" "$out"
  # The other cores RomM web's player offers a platform (#526), picked in
  # the platform's settings: from the forks and at the commits as above.
  # Left out: MAME 2003, whose romsets MAME 2003-Plus plays too, as it would
  # take the app over the App Store's 200 MB; and DeSmuME, which keeps a
  # game's own save in a file of its own, so it would never reach RomM.
  # Nintendo 64 (GPL-2.0), with its older renderers (Glide64, gln64, Rice)
  # in OpenGL ES 2. Its tvOS target is 32-bit ARM's, without OpenGL.
  # Its CPU adds past 32 bits and counts on that wrapping round (-fwrapv):
  # without, no game gets past the console's own start-up check.
  build parallel_n64 https://github.com/EmulatorJS/parallel-n64.git 56f4daf8ec9b00d51d7db88e3c34c381294dbde0 . Makefile "$sdkname" "$out" \
    "-Dfdopen=fdopen -fwrapv -fno-strict-aliasing" "" "sed -i '' '/platform), tvos-arm64)/,/^# Theos iOS/{s/ -marm//;s/ -mfpu=neon -mfloat-abi=softfp//;s/HAVE_OPENGL=0/HAVE_OPENGL=1/;s/FORCE_GLES=1/GLES=1/;s/MINVERSION = .*/GL_LIB := -framework OpenGLES/;s/ -DARM -D__arm__ -DARM_ASM -D__NEON_OPT//;}' Makefile"
  # NES and Famicom (GPL-2.0).
  build nestopia https://github.com/EmulatorJS/nestopia.git 6b08ec9148bd4cedc893ed0c97bc64061d044399 libretro Makefile "$sdkname" "$out"
  # PlayStation (GPL-2.0): Beetle PSX HW, on its interpreter.
  build mednafen_psx_hw https://github.com/EmulatorJS/beetle-psx-libretro.git 4c271be26d8e456ab8a3900703af40a2d018235b . Makefile "$sdkname" "$out" \
    -Dfdopen=fdopen "HAVE_OPENGL=1 HAVE_HW=0"
  # Arcade, Capcom's CPS-1 and CPS-2 (FB Alpha's licence, non-commercial).
  build fbalpha2012_cps1 https://github.com/EmulatorJS/fbalpha2012_cps1.git d6f5267a3abe8b079ed31d2ab3521911e6498372 . makefile.libretro "$sdkname" "$out" \
    -Dfdopen=fdopen
  build fbalpha2012_cps2 https://github.com/EmulatorJS/fbalpha2012_cps2.git 3fb5b89d2ab719e45e814e1ad0b5ff721bffdff2 . makefile.libretro "$sdkname" "$out" \
    -Dfdopen=fdopen
  # Master System (GPL-2.0).
  build smsplus https://github.com/EmulatorJS/smsplus-gx.git c642bbd0680b5959180a420036108893d0aec961 . Makefile.libretro "$sdkname" "$out"
  # Amstrad CPC (MIT). Its zlib takes Apple's systems for the classic Mac OS.
  build crocods https://github.com/EmulatorJS/libretro-crocods.git be00fb904da08d66221017f6708508298f17ff07 . Makefile "$sdkname" "$out" "" "" \
    "sed -i '' 's/ && !defined(TARGET_OS_MAC)//' deps/libz/zconf.h && ! grep -q 'TARGET_OS_MAC' deps/libz/zconf.h"
  # Philips CD-i (GPL-2.0).
  same_cdi_build "$sdkname" "$out"
  # Dreamcast (GPL-2.0), which RomM web doesn't play: as RomM's iOS app
  # builds it, at the commit it does, drawing with OpenGL ES 3 on its SH4
  # interpreter (TARGET_NO_REC; IOS takes tvOS down its GLES path), the
  # interpreter's clock raised from an eighth to half (CPU_RATIO 2) for
  # full speed.
  cmake_build flycast https://github.com/flyinghead/flycast.git a172e0001351dfbc49b86860a13d5390b1c493fe "$sdkname" "$out" flycast_libretro \
    "$(tvos_cmake "$sdkname") -DLIBRETRO=ON -DUSE_OPENGL=ON -DUSE_VULKAN=ON -DIOS=ON '-DCMAKE_C_FLAGS=-fno-common -DTARGET_NO_REC -DIOS' '-DCMAKE_CXX_FLAGS=-fno-common -DTARGET_NO_REC -DIOS'" \
    "sed -i '' 's/static constexpr int CPU_RATIO = [0-9]*;/static constexpr int CPU_RATIO = 2;/' core/hw/sh4/sh4_interpreter.h"
  # PSP (GPL-2.0), with its own iOS toolchain's tvOS mode; its CPU on its
  # IR interpreter (a core option the app sets). For the simulator, the
  # SDK and target swapped in, and an ffmpeg built for it.
  if [ "$sdkname" = appletvos ]; then
    ppsspp_platform=
    ppsspp_patch=ppsspp_ffmpeg
  else
    ppsspp_platform="-DCMAKE_IOS_SDK_ROOT=$(xcrun --sdk appletvsimulator --show-sdk-path) \
      '-DCMAKE_C_FLAGS=-target arm64-apple-tvos26.0-simulator' '-DCMAKE_CXX_FLAGS=-target arm64-apple-tvos26.0-simulator'"
    ppsspp_patch=ppsspp_ffmpeg_simulator
  fi
  cmake_build ppsspp https://github.com/EmulatorJS/ppsspp.git 8dced034c06ce52303262de5dd2c07f430cedf4f "$sdkname" "$out" ppsspp_libretro \
    "-DCMAKE_TOOLCHAIN_FILE=\$tmp/cmake/Toolchains/ios.cmake -DIOS_PLATFORM=TVOS -DLIBRETRO=ON -DUSE_DISCORD=OFF -DUSE_SYSTEM_FFMPEG=OFF $ppsspp_platform" \
    "$ppsspp_patch" \
    "ext/armips ext/glslang ext/SPIRV-Cross ext/rapidjson ext/miniupnp ext/zstd ext/cpu_features ext/rcheevos ext/naett ext/libchdr ext/lua ext/OpenXR-SDK"
}

# The core `name` built for `sdkname` into `dir`, as the framework the app
# loads it from: Frameworks/<core>.framework/<core>.
framework() {
  name=$1
  sdkname=$2
  dir=$3
  core=${name}_libretro_tvos
  fw="$dir/$core.framework"
  case $sdkname in
    appletvos) platform=AppleTVOS ;;
    *) platform=AppleTVSimulator ;;
  esac
  mkdir -p "$fw"
  mv "$dir/$core.dylib" "$fw/$core"
  install_name_tool -id "@rpath/$core.framework/$core" "$fw/$core" 2>/dev/null
  cat >"$fw/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>CFBundleDevelopmentRegion</key>
	<string>en</string>
	<key>CFBundleExecutable</key>
	<string>$core</string>
	<key>CFBundleIdentifier</key>
	<string>org.libretro.$(echo "$name" | tr _ -)</string>
	<key>CFBundleInfoDictionaryVersion</key>
	<string>6.0</string>
	<key>CFBundleName</key>
	<string>$core</string>
	<key>CFBundlePackageType</key>
	<string>FMWK</string>
	<key>CFBundleShortVersionString</key>
	<string>1.0</string>
	<key>CFBundleSupportedPlatforms</key>
	<array>
		<string>$platform</string>
	</array>
	<key>CFBundleVersion</key>
	<string>1</string>
	<key>MinimumOSVersion</key>
	<string>26.0</string>
</dict>
</plist>
PLIST
  codesign --force --sign - --timestamp=none "$fw" 2>/dev/null
}

cores appletvos "$stage/appletvos"
cores appletvsimulator "$stage/appletvsimulator"
for dylib in "$stage"/appletvos/*_libretro_tvos.dylib; do
  name=$(basename "$dylib" _libretro_tvos.dylib)
  for sdkname in appletvos appletvsimulator; do
    framework "$name" "$sdkname" "$stage/$sdkname"
  done
  rm -rf "Cores/${name}_libretro_tvos.xcframework"
  xcodebuild -create-xcframework \
    -framework "$stage/appletvos/${name}_libretro_tvos.framework" \
    -framework "$stage/appletvsimulator/${name}_libretro_tvos.framework" \
    -output "Cores/${name}_libretro_tvos.xcframework" >/dev/null
done
rm -rf "$stage"
