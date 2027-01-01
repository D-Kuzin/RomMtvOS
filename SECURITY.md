# Security

## Reporting a problem

Write to daniel@kuzin.dk, not in a public issue. Say which version of the app it's in (Settings › About) and how to make it happen; a file that causes it helps. Leave out sign-ins and tokens of your own.

## Versions that get fixes

The newest one on the App Store and TestFlight. Fixes come in a new version; older ones get none.

## What the app trusts

- **The RomM server you sign in to.** It gets your sign-in, and decides what the app shows and plays. Use `https` if it's reached from outside your home: with `http`, others on the network can read the sign-in.
- **The games and BIOS files on it.** The built-in emulators (libretro cores) read them inside the app, and weren't written to withstand files made to attack them. tvOS keeps the app apart from other apps and the system, but not from its own data, the sign-in included. Only play files you trust.
- **The streaming container** your RomM server sends the app to. It gets the token of that session, not your sign-in.

What isn't trusted, and is a problem worth reporting:

- The sign-in going anywhere but to the server's own address.
- A file name, from the server or in an archive, that puts a file outside its folder.
- A damaged archive, save state or stream that crashes the app or does worse.

Problems in an emulator or a library itself are best reported to its makers (Settings › About names them), and here too if the app should update it.
