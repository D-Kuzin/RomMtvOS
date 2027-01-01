# Privacy Policy

_Last updated: 1 January 2027_

RomM TV ("the app") is a client for a RomM server that you run or have access to.

## What the app collects

Nothing. The app has no analytics, no advertising, no tracking and no accounts with the developer. It sends the developer nothing. The developer runs no servers for it, so there is no data kept about you, and no retention period or server location to state.

## Crash reports

The app has no crash reporting of its own. Apple's can reach the developer, who uses them only to fix the app:

- **From the App Store:** only if you've chosen to share analytics with app developers in the Apple TV's Settings. You can change that there at any time.
- **From TestFlight:** Apple always collects crash logs and usage information from beta apps and shares them with the developer. They may include your name and email address. See [TestFlight & Privacy](https://www.apple.com/legal/privacy/data/en/test-flight/).

## Where your data goes

- **Your RomM server.** The app connects to the server address you enter. It sends your sign-in, then loads your library and saves your play data there: saves, save states, play status, play time, screenshots you take, collections and devices. That data stays on your server, under your control.
- **RetroAchievements.** Only if you sign in to RetroAchievements: the app sends your username, the game you're playing and how far you are in it, and the achievements you unlock to retroachievements.org. Achievements unlocked offline are sent once it can be reached. Achievement images your server doesn't have load from there. Your password is used once to get a token and is never stored. Their privacy policy applies to that service.
- **WebRTC.** Only if you choose WebRTC for streaming, or join a game that streams with it: to find a way to your server, the app asks the STUN or TURN servers your server names for your network's address. Unless your server is set otherwise, that's Google's (stun.l.google.com). They see your IP address, and the privacy policy of whoever runs them applies.
- **Images.** Artwork loads from the addresses your RomM server provides. Some covers and age rating icons load directly from IGDB (igdb.com); those requests carry no personal data.
- **Guides.** Only if you open the list of walkthroughs to choose for a game: the app gets GameFAQs' list for that game, and the guide you choose, from the Internet Archive (archive.org), and saves the guide to your RomM server. The requests name the game and the guide and carry no personal data. Their privacy policy applies to that service.

## What is stored on the Apple TV

Sign-in tokens, the PIN of a profile that has one, and achievements not yet sent to RetroAchievements are stored in the Keychain. Settings, profiles, downloaded games, cached images and progress not yet sent to your RomM server are stored in the app's own container. Deleting the app removes them.

## Contact

Questions: open an issue at https://github.com/D-Kuzin/RomMtvOS/issues
