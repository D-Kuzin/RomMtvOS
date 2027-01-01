# Emulators and libraries in RomM TV

The same list is in the app, under Settings › About. Each keeps its own licence; the full texts are in [`licences`](licences).

Several emulators are for non-commercial use only. RomM TV is free, without ads or purchases.

## Emulators

The app's emulators are libretro cores, built from the sources below by [`scripts/fetch-cores.sh`](scripts/fetch-cores.sh), which also holds every change made to them, together with [`scripts/patches`](scripts/patches).

| Name | For | By | Licence | Source | Changed here |
|---|---|---|---|---|---|
| Snes9x | Super Nintendo | Snes9x Team | [Snes9x licence (non-commercial)](licences/Snes9x.txt) | [github.com/snes9xgit/snes9x](https://github.com/snes9xgit/snes9x) at `8dc2d19` |  |
| FCEUmm | NES, Famicom Disk System | FCEU Team, CaH4e3 | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/libretro/libretro-fceumm](https://github.com/libretro/libretro-fceumm) at `3544ff5` |  |
| Gambatte | Game Boy, Game Boy Color | Sinamas | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/libretro/gambatte-libretro](https://github.com/libretro/gambatte-libretro) at `811b1f7` |  |
| mGBA | Game Boy Advance | endrift | [MPL-2.0](licences/MPL-2.0.txt) | [github.com/libretro/mgba](https://github.com/libretro/mgba) at `c9bbf28` |  |
| Genesis Plus GX | Mega Drive, Mega-CD, Master System, Game Gear | Charles MacDonald, Eke-Eke | [Genesis Plus GX licence (non-commercial)](licences/GenesisPlusGX.txt) | [github.com/libretro/Genesis-Plus-GX](https://github.com/libretro/Genesis-Plus-GX) at `def3a7c` |  |
| PCSX ReARMed | PlayStation | PCSX Team, notaz, Exophase | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/libretro/pcsx_rearmed](https://github.com/libretro/pcsx_rearmed) at `6365a75` |  |
| Mupen64Plus-Next | Nintendo 64 | m4xw, Hacktarux, gonetz, GLideN64 Contributors, Mupen64Plus Team | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/mupen64plus-libretro-nx](https://github.com/EmulatorJS/mupen64plus-libretro-nx) at `c35e55e` |  |
| melonDS | Nintendo DS | Arisotura | [GPL-3.0](licences/GPL-3.0.txt) | [github.com/EmulatorJS/melonDS](https://github.com/EmulatorJS/melonDS) at `18a057d` |  |
| MAME 2003-Plus | Arcade | MAMEdev, MAME 2003-Plus Team | [MAME licence (non-commercial)](licences/MAME2003Plus.txt) | [github.com/EmulatorJS/mame2003-plus-libretro](https://github.com/EmulatorJS/mame2003-plus-libretro) at `3a72dae` |  |
| FinalBurn Neo | Arcade, Neo Geo | Team FBNeo | [FBNeo licence (non-commercial)](licences/FBNeo.txt) | [github.com/EmulatorJS/FBNeo](https://github.com/EmulatorJS/FBNeo) at `dedd04f` |  |
| Stella 2014 | Atari 2600 | Stephen Anthony, Bradford Mott, Eckhard Stolberg, Brian Watson | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/stella2014-libretro](https://github.com/EmulatorJS/stella2014-libretro) at `1f578c3` |  |
| a5200 | Atari 5200 | Petr Stehlik, zx81, Alekmaul, wavemotion-dave | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/a5200](https://github.com/EmulatorJS/a5200) at `ad6fa8c` |  |
| ProSystem | Atari 7800 | Greg Stanton, Brian Berlin, Leonis, Greg DeMent | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/prosystem-libretro](https://github.com/EmulatorJS/prosystem-libretro) at `f73c953` |  |
| Handy | Atari Lynx | K. Wilkins | [zlib](licences/Zlib-Handy.txt) | [github.com/EmulatorJS/libretro-handy](https://github.com/EmulatorJS/libretro-handy) at `266708c` |  |
| Beetle NeoPop | Neo Geo Pocket (Color) | neopop_uk, Mednafen Team | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/beetle-ngp-libretro](https://github.com/EmulatorJS/beetle-ngp-libretro) at `10f91c1` |  |
| Beetle WonderSwan | WonderSwan (Color) | Dox, Mednafen Team | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/beetle-wswan-libretro](https://github.com/EmulatorJS/beetle-wswan-libretro) at `fbc945d` |  |
| Beetle PCE | PC Engine, TurboGrafx-16 and CD, SuperGrafx | Mednafen Team | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/beetle-pce-libretro](https://github.com/EmulatorJS/beetle-pce-libretro) at `e1ac90d` |  |
| Beetle VB | Virtual Boy | Mednafen Team | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/beetle-vb-libretro](https://github.com/EmulatorJS/beetle-vb-libretro) at `f94d3e8` |  |
| Gearcoleco | ColecoVision | Nacho Sanchez | [GPL-3.0](licences/GPL-3.0.txt) | [github.com/EmulatorJS/Gearcoleco](https://github.com/EmulatorJS/Gearcoleco) at `f80af5d` |  |
| PicoDrive | Sega 32X | notaz, fdave, irixxxx | [PicoDrive licence (non-commercial)](licences/PicoDrive.txt) | [github.com/EmulatorJS/picodrive](https://github.com/EmulatorJS/picodrive) at `975cdaf` |  |
| Yabause | Sega Saturn | Guillaume Duhamel, Theo Berkau, Anders Montonen | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/yabause](https://github.com/EmulatorJS/yabause) at `e24ebfc` |  |
| Opera | 3DO | trapexit, JohnnyDude, FreeDO team | [LGPL (FreeDO's, non-commercial)](licences/Opera-FreeDO.txt), [LGPL-2.1](licences/LGPL-2.1.txt) | [github.com/EmulatorJS/opera-libretro](https://github.com/EmulatorJS/opera-libretro) at `4449942` |  |
| Virtual Jaguar | Atari Jaguar | Joseph Mattiello, David Raingeard, Shamus | [GPL-3.0](licences/GPL-3.0.txt) | [github.com/EmulatorJS/virtualjaguar-libretro](https://github.com/EmulatorJS/virtualjaguar-libretro) at `2279c72` |  |
| PPSSPP | PlayStation Portable | Henrik Rydgård | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/ppsspp](https://github.com/EmulatorJS/ppsspp) at `8dced03` |  |
| Flycast | Dreamcast | flyinghead | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/flyinghead/flycast](https://github.com/flyinghead/flycast) at `a172e00` | Its interpreter's clock raised (CPU_RATIO 2). |
| DOSBox Pure | DOS | DOSBox Team, Psyraven | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/dosbox-pure](https://github.com/EmulatorJS/dosbox-pure) at `bdabec1` |  |
| VICE | Commodore 64, 128, VIC-20, PET, Plus/4 | VICE Team | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/vice-libretro](https://github.com/EmulatorJS/vice-libretro) at `f277988` |  |
| PUAE | Amiga, CD32 | UAE Team | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/libretro-uae](https://github.com/EmulatorJS/libretro-uae) at `f1c2486` |  |
| Caprice32 | Amstrad CPC | Ulrich Doewich, dantoine | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/libretro-cap32](https://github.com/EmulatorJS/libretro-cap32) at `310cc57` |  |
| Fuse | ZX Spectrum | Team Fuse | [GPL-3.0](licences/GPL-3.0.txt) | [github.com/EmulatorJS/fuse-libretro](https://github.com/EmulatorJS/fuse-libretro) at `046de56` |  |
| Beetle PC-FX | PC-FX | Mednafen Team | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/beetle-pcfx-libretro](https://github.com/EmulatorJS/beetle-pcfx-libretro) at `b517023` |  |
| PrBoom | Doom | id Software, TeamTNT, Lee Killough, Florian Schulze, Colin Phipps, Neil Stevens, Andrey Budko | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/libretro-prboom](https://github.com/EmulatorJS/libretro-prboom) at `dfdad48` |  |
| SAME CDi | Philips CD-i | MAMEdev | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/same_cdi](https://github.com/EmulatorJS/same_cdi) at `810a5e3` | Each game started anew, its own pacing off, longer file paths, its zlib for tvOS (scripts/patches). |
| ParaLLEl N64 | Nintendo 64 | Hacktarux, Mupen64Plus Team, Tiny Tiger, libretro | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/parallel-n64](https://github.com/EmulatorJS/parallel-n64) at `56f4daf` | Its makefile's tvOS build, made 64-bit and with OpenGL ES. |
| Nestopia | NES | Martin Freij, R. Danbrook, Rupert Carmichael | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/nestopia](https://github.com/EmulatorJS/nestopia) at `6b08ec9` |  |
| Beetle PSX HW | PlayStation | Mednafen Team, simias, libretro | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/beetle-psx-libretro](https://github.com/EmulatorJS/beetle-psx-libretro) at `4c271be` |  |
| FB Alpha 2012 CPS-1 | Arcade (Capcom CPS-1) | Team FB Alpha | [FB Alpha licence (non-commercial)](licences/FBAlpha.txt) | [github.com/EmulatorJS/fbalpha2012_cps1](https://github.com/EmulatorJS/fbalpha2012_cps1) at `d6f5267` |  |
| FB Alpha 2012 CPS-2 | Arcade (Capcom CPS-2) | Team FB Alpha | [FB Alpha licence (non-commercial)](licences/FBAlpha.txt) | [github.com/EmulatorJS/fbalpha2012_cps2](https://github.com/EmulatorJS/fbalpha2012_cps2) at `3fb5b89` |  |
| SMS Plus GX | Master System II | Charles MacDonald, gameblabla | [GPL-2.0](licences/GPL-2.0.txt) | [github.com/EmulatorJS/smsplus-gx](https://github.com/EmulatorJS/smsplus-gx) at `c642bbd` |  |
| CrocoDS | Amstrad CPC | RedBug | [MIT](licences/MIT-CrocoDS.txt) | [github.com/EmulatorJS/libretro-crocods](https://github.com/EmulatorJS/libretro-crocods) at `be00fb9` | Its zlib for tvOS. |

## Libraries and artwork

| Name | For | By | Licence | Source | Changed here |
|---|---|---|---|---|---|
| rcheevos | RetroAchievements while playing on this Apple TV | RetroAchievements | [MIT](licences/MIT-rcheevos.txt) | [github.com/RetroAchievements/rcheevos](https://github.com/RetroAchievements/rcheevos) at `12.5.0` |  |
| UnRAR | Games kept in RAR archives | Alexander L. Roshal | [UnRAR licence (freeware)](licences/UnRAR.txt) | [rarlab.com/rar_add.htm](https://rarlab.com/rar_add.htm) at `7.3.3` |  |
| LZMA SDK | Games kept in 7z archives | Igor Pavlov | Public domain | [github.com/ip7z/7zip](https://github.com/ip7z/7zip) at `26.06` | PPMd decoding turned on (Z7_PPMD_SUPPORT in 7zDec.c). |
| WebRTC | Streaming over WebRTC | The WebRTC project authors | [BSD-3-Clause](licences/BSD-WebRTC.txt) | [github.com/webrtc-sdk/webrtc](https://github.com/webrtc-sdk/webrtc) at `150.7871.10` |  |
| FFmpeg | PSP games' videos (in PPSSPP) | FFmpeg developers | [LGPL-2.1](licences/LGPL-2.1.txt) | [github.com/hrydgard/ppsspp-ffmpeg](https://github.com/hrydgard/ppsspp-ffmpeg) at `654c7da` |  |
| Swift OpenAPI Runtime | Talking to your RomM server | Apple Inc. | [Apache-2.0](licences/Apache-2.0.txt) | [github.com/apple/swift-openapi-runtime](https://github.com/apple/swift-openapi-runtime) at `1.13.4` |  |
| Swift OpenAPI URLSession | Talking to your RomM server | Apple Inc. | [Apache-2.0](licences/Apache-2.0.txt) | [github.com/apple/swift-openapi-urlsession](https://github.com/apple/swift-openapi-urlsession) at `1.4.0` |  |
| Swift HTTP Types | Talking to your RomM server | Apple Inc. | [Apache-2.0](licences/Apache-2.0.txt) | [github.com/apple/swift-http-types](https://github.com/apple/swift-http-types) at `1.8.0` |  |
| Material Design Icons | The app's icons, as RomM web's | Pictogrammers | [Apache-2.0](licences/Apache-2.0.txt) | [github.com/Templarian/MaterialDesign-SVG](https://github.com/Templarian/MaterialDesign-SVG) at `7.4.47` |  |
| Gamepad-Asset-Pack | The drawings of controllers | Al. Lopez | [MIT](licences/MIT-Gamepad-Asset-Pack.txt) | [github.com/AL2009man/Gamepad-Asset-Pack](https://github.com/AL2009man/Gamepad-Asset-Pack) at `a6d1113` | Only their outlines, without logos and colors. |
| OpenEmu SNES9x | The list of SNES games for the multitap | OpenEmu Team | [BSD-3-Clause](licences/BSD-OpenEmu.txt) | [github.com/OpenEmu/SNES9x-Core](https://github.com/OpenEmu/SNES9x-Core) at `6b1495d` | Only its list of games. |
