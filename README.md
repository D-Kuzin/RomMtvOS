<div align="center">
  <img src="icon.png" width="220" alt="RomM TV's icon">

  <h1>RomM TV</h1>

  <h3>Your self-hosted RomM library, on Apple TV.</h3>

  <a href="https://testflight.apple.com/join/yJEuuabK"><b>Join the TestFlight beta</b></a> ·
  <a href="https://github.com/D-Kuzin/RomMtvOS/issues/new/choose">Report a bug</a> ·
  <a href="PRIVACY.md">Privacy</a>
</div>

# Overview

Browse, play and stream your game collection from the sofa. RomM TV connects to your own [RomM](https://github.com/rommapp/romm) server, plays games on the Apple TV itself or streams them from the server, and keeps your saves in sync. No games are included: it shows and plays only what's on your server.

<p align="center">
  <a href="https://testflight.apple.com/join/yJEuuabK"><img src="screenshots/showcase.gif" alt="A tour of RomM TV: Home, platforms, a game, achievements, snapshots, switching profile and playing" width="1000"></a>
</p>

## Contents

- [Features](#features)
- [Platforms](#platforms)
- [Installation](#installation)
- [Screenshots](#screenshots)
  - [Home and your library](#home-and-your-library)
  - [Profiles and signing in](#profiles-and-signing-in)
  - [Game pages](#game-pages)
  - [Manuals and walkthroughs](#manuals-and-walkthroughs)
  - [Saves and save states](#saves-and-save-states)
  - [RetroAchievements](#retroachievements)
  - [Play on the Apple TV](#play-on-the-apple-tv)
  - [Install games from RomM on the web](#install-games-from-romm-on-the-web)
  - [Stream from your server](#stream-from-your-server)
  - [Controllers and settings](#controllers-and-settings)
- [Report a bug or suggest something](#report-a-bug-or-suggest-something)
- [Where's the code?](#wheres-the-code)
- [Privacy](#privacy)
- [Credits](#credits)

## Features

- [Play on the Apple TV](#play-on-the-apple-tv) with built-in emulators, or [stream from your server](#stream-from-your-server) with hardware video decoding
- Keep [saves and states](#saves-and-save-states) in sync with RomM, and go back to an earlier snapshot
- Earn [RetroAchievements](#retroachievements), and see your progress in every game
- Switch between [profiles](#profiles-and-signing-in), even on different servers, with an optional PIN
- Read [manuals and walkthroughs](#manuals-and-walkthroughs) on the TV, also while you play
- [Send a game to the Apple TV](#install-games-from-romm-on-the-web) from RomM on the web
- Play together on your server, or invite a friend's browser
- Use the Siri Remote or [your own controller](#controllers-and-settings), with buttons you choose
- Free, without ads, tracking or purchases

## Platforms

Games play in two ways: on the Apple TV itself, or streamed from your RomM server. Where both work, you choose for each platform in Settings.

| | On the Apple TV | Streamed only |
|---|---|---|
| **Nintendo** | NES, Famicom Disk System\*, Super Nintendo, Nintendo 64, Game Boy, Game Boy Color, Game Boy Advance, Nintendo DS, Virtual Boy | GameCube, Wii, Wii U, Switch, DSi, 3DS, Pokémon Mini |
| **Sony** | PlayStation, PlayStation Portable | PlayStation 2, PlayStation 3, PlayStation 4 |
| **Sega** | Master System, Game Gear, Mega Drive / Genesis, Mega-CD / Sega CD\*, 32X, Saturn, Dreamcast | SG-1000, Pico, Model 3 |
| **Microsoft** | | Xbox, Xbox 360 |
| **Atari** | 2600, 5200, 7800, Lynx, Jaguar | Jaguar CD, 8-bit computers, ST |
| **NEC** | PC Engine / TurboGrafx-16, PC Engine CD / TurboGrafx-CD\*, SuperGrafx, PC-FX\* | PC-8800, PC-9800 |
| **SNK** | Neo Geo, Neo Geo Pocket, Neo Geo Pocket Color | Neo Geo CD |
| **Arcade** | Games for MAME 2003-Plus and FinalBurn Neo | Games for current MAME |
| **Commodore** | Commodore 64, Commodore 128†, VIC-20, PET†, Plus/4, Amiga, Amiga CD32 | CDTV |
| **Other consoles** | 3DO\*, ColecoVision, Philips CD-i\*, WonderSwan, WonderSwan Color | Intellivision, Vectrex, Odyssey² / Videopac, Arcadia 2001, Channel F, Super Cassette Vision, Supervision, Pocket Challenge V2 |
| **Computers and more** | DOS, Doom†, ZX Spectrum, Amstrad CPC† | MSX, MSX2, Apple II, Sharp X68000, TI-83, ScummVM |

\* Needs a BIOS on your RomM server to play on the Apple TV. Some others need one too, for some games or when streamed.<br>
† Plays on the Apple TV only. Everything else in that column can be streamed as well.

What you can stream depends on how your server is set up. The list is what RomM's streaming supports at the moment, and some of it is less tested: see [RomM's guide](https://docs.romm.app/latest/using/emulator-streaming/).

## Installation

1. Install [TestFlight](https://apps.apple.com/app/testflight/id899247664) on your Apple TV.
2. Open the [public TestFlight link](https://testflight.apple.com/join/yJEuuabK) on your iPhone, iPad or Mac, signed in with the same Apple Account, and accept.
3. Open TestFlight on the Apple TV and install RomM TV.

You need:

- An Apple TV with tvOS 26 or later
- A RomM server, version 5.4 or later
- For streaming, a RomM server with streaming set up. Playing on the Apple TV needs nothing extra.

No server yet? Enter RomM's public demo, `https://demo.romm.app`, and choose **Continue Without Account**.

## Screenshots

### Home and your library

- Continue playing, recommendations, recent additions and collections on Home
- Browse by platform or collection, or search everything
- Pick up where you left off from the Top Shelf, without opening the app first

| | |
|---|---|
| ![Home](screenshots/home.jpg)<br>Home | ![The sidebar](screenshots/sidebar.jpg)<br>The sidebar |
| ![The Top Shelf](screenshots/top-shelf.jpg)<br>The Top Shelf | ![Platforms](screenshots/platforms.jpg)<br>Platforms |
| ![A platform's games](screenshots/platform.jpg)<br>A platform's games | ![Collections on Home](screenshots/collections.jpg)<br>Collections on Home |
| ![A collection](screenshots/collection.jpg)<br>A collection | ![Search](screenshots/search.jpg)<br>Search |

### Profiles and signing in

- Sign in with a QR code, a pairing code, or a username and password
- Servers on your network are found automatically
- Profiles for everyone in the house, even on different servers, with an optional PIN

| | |
|---|---|
| ![Signing in](screenshots/sign-in.jpg)<br>Signing in | ![Switch Profile](screenshots/switch-profile.jpg)<br>Switch Profile |
| ![A PIN for a profile](screenshots/pin.jpg)<br>A PIN for a profile | ![Your account](screenshots/settings-account.jpg)<br>Your account |

### Game pages

- Logos, fan art, videos and screenshots, where your server has them
- Your own screenshots, taken while you play
- Play time, with a calendar and every session
- Similar games, ratings, versions and box art

| | |
|---|---|
| ![The Wind Waker HD](screenshots/game-page.jpg)<br>The Wind Waker HD | ![Mario Kart Wii](screenshots/game-page-mario-kart.jpg)<br>Mario Kart Wii |
| ![Super Mario 64](screenshots/game-page-mario-64.jpg)<br>Super Mario 64 | ![More actions](screenshots/game-page-menu.jpg)<br>More actions |
| ![Video, screenshots and saves](screenshots/game-page-screenshots.jpg)<br>Video, screenshots and saves | ![Your own screenshots](screenshots/game-page-my-screenshots.jpg)<br>Your own screenshots |
| ![A screenshot in full screen](screenshots/screenshot-viewer.jpg)<br>A screenshot in full screen | ![Play time](screenshots/play-time.jpg)<br>Play time |
| ![Similar games](screenshots/similar-games.jpg)<br>Similar games | |

### Manuals and walkthroughs

- Read a game's manual on the TV, and zoom in
- Read a walkthrough beside it, or choose one from GameFAQs
- Both open from the in-game menu too

| | |
|---|---|
| ![A manual](screenshots/manual.jpg)<br>A manual | ![A walkthrough](screenshots/walkthrough.jpg)<br>A walkthrough |
| ![Choosing a walkthrough](screenshots/choose-walkthrough.jpg)<br>Choosing a walkthrough | ![A walkthrough while playing](screenshots/stream-walkthrough.jpg)<br>A walkthrough while playing |

### Saves and save states

- They sync with RomM, so you can carry on in the browser or on another device
- Play from any of them, or go back in a channel's timeline of snapshots

| | |
|---|---|
| ![Saves and states](screenshots/game-page-saves.jpg)<br>Saves and states | ![Choosing what to play from](screenshots/load-progress.jpg)<br>Choosing what to play from |
| ![A timeline of snapshots](screenshots/channels.jpg)<br>A timeline of snapshots | ![Loading one while you play](screenshots/menu-load.jpg)<br>Loading one while you play |

### RetroAchievements

- Earn achievements in games played on the Apple TV, and see those from streamed games
- See what you've earned, when, and how many others have
- Achievements unlocked offline are sent later

Unlocks in games played on the Apple TV count as softcore for now, until RetroAchievements approves the app for hardcore.

| | |
|---|---|
| ![Progress on a game's page](screenshots/game-page-achievements.jpg)<br>Progress on a game's page | ![Earned achievements](screenshots/achievements.jpg)<br>Earned achievements |
| ![An achievement](screenshots/achievement.jpg)<br>An achievement | ![In the in-game menu](screenshots/menu-achievements.jpg)<br>In the in-game menu |

### Play on the Apple TV

- Built-in emulators for many consoles, handhelds, arcade machines and home computers ([the full list](THIRD-PARTY.md))
- Fast-forward, rewind and game speed
- Bezels, a CRT filter, aspect ratios and cheats
- Rumble, and several players

| | |
|---|---|
| ![Nintendo 64, with a bezel](screenshots/play.jpg)<br>Nintendo 64, with a bezel | ![Mega Drive, with the CRT filter](screenshots/play-crt-filter.jpg)<br>Mega Drive, with the CRT filter |
| ![Game Boy Advance](screenshots/play-game-boy-advance.jpg)<br>Game Boy Advance | ![The in-game menu](screenshots/menu.jpg)<br>The in-game menu |
| ![Picture](screenshots/menu-picture.jpg)<br>Picture | ![Speed](screenshots/menu-speed.jpg)<br>Speed |
| ![Controllers and players](screenshots/menu-controllers.jpg)<br>Controllers and players | ![Buttons](screenshots/menu-buttons.jpg)<br>Buttons |
| ![Emulator settings](screenshots/menu-settings.jpg)<br>Emulator settings | ![Walkthroughs](screenshots/menu-walkthrough.jpg)<br>Walkthroughs |

### Install games from RomM on the web

- Choose **Install on Device** in RomM web, pick your Apple TV, and the game downloads to it
- Its progress shows in the top right corner, whatever you're doing in the app
- Games sent while the app is closed wait for it, and download in the background
- Download from a game's page too, and delete downloads in Settings

| | |
|---|---|
| ![A game downloading, top right](screenshots/downloading.jpg)<br>A game downloading, top right | ![Downloaded games](screenshots/settings-downloads.jpg)<br>Downloaded games |

### Stream from your server

- Play games that run on your RomM server, with hardware video decoding
- Choose the quality, resolution, video format and frame rate, also while you play
- See how the stream runs, and why it may stutter
- Play together: join others on your server and chat, or invite a friend's browser with a QR code
- Save and Exit hands the game back to the server, ready for next time

| | |
|---|---|
| ![The Wind Waker HD, streamed](screenshots/stream.jpg)<br>The Wind Waker HD, streamed | ![Mario Kart Wii, with stream statistics](screenshots/stream-statistics.jpg)<br>Mario Kart Wii, with stream statistics |
| ![Starting a stream](screenshots/stream-starting.jpg)<br>Starting a stream | ![The in-game menu](screenshots/stream-menu.jpg)<br>The in-game menu |
| ![Stream quality](screenshots/stream-quality.jpg)<br>Stream quality | ![Chat](screenshots/stream-chat.jpg)<br>Chat |
| ![Inviting a friend (code blurred here)](screenshots/stream-invite.jpg)<br>Inviting a friend (code blurred here) | ![Streaming settings](screenshots/settings-streaming.jpg)<br>Streaming settings |
| ![Advanced streaming settings](screenshots/settings-stream-advanced.jpg)<br>Advanced streaming settings | |

### Controllers and settings

- The Siri Remote or any game controller that works with Apple TV
- Buttons for one game, its platform or all games, for each type of controller
- Settings for each platform: where its games play, their picture and their emulator

| | |
|---|---|
| ![A controller's settings](screenshots/settings-controller.jpg)<br>A controller's settings | ![Testing a controller](screenshots/controller-test.jpg)<br>Testing a controller |
| ![A platform's settings](screenshots/settings-platform.jpg)<br>A platform's settings | ![What Home shows](screenshots/settings-interface.jpg)<br>What Home shows |
| ![What covers show](screenshots/settings-gallery.jpg)<br>What covers show | ![Library](screenshots/settings-library.jpg)<br>Library |
| ![About](screenshots/settings-about.jpg)<br>About | ![What's New](screenshots/whats-new.jpg)<br>What's New |

## Report a bug or suggest something

[Open an issue](https://github.com/D-Kuzin/RomMtvOS/issues/new/choose) and pick a form: **Bug report** or **Feature request**. The form asks for what's needed to find the problem. Search the [open issues](https://github.com/D-Kuzin/RomMtvOS/issues) first, in case it's known.

- Issues are public. Leave out passwords, tokens and your server's address, in screenshots too.
- Don't attach or link to games or BIOS files.
- Something wrong in RomM itself, on the web too, belongs with [RomM](https://github.com/rommapp/romm/issues).
- Report a security problem privately: see [SECURITY.md](SECURITY.md).

## Where's the code?

The app's own code isn't public yet. RomM TV is still in beta, and for now it's developed in a private repository. The plan is to publish the code here under the Mozilla Public License 2.0.

What's here already is the part that comes from others: each emulator and library in the app, its licence and exact source, and the script and patches the emulators are built with. See [THIRD-PARTY.md](THIRD-PARTY.md).

## Privacy

No analytics, tracking or ads, and the developer runs no servers for the app. See the [privacy policy](PRIVACY.md).

## Credits

RomM TV is an unofficial app. It isn't affiliated with the RomM project, or with any game or console maker. The RomM logo, platform icons and colours come from [RomM](https://github.com/rommapp/romm) (AGPL-3.0). The games in the screenshots belong to their owners, and are shown only to present the app. None come with it.
