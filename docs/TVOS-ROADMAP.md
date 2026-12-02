# Apple TV roadmap

Work the milestones in order. Each one ends with something that runs. Do not start a milestone until the one before it is checked on screen.

## M0 Machine ready

The steps in `APPLE-SETUP.md` are done.

Done when `xcodebuild -version` prints a 27 release, `xcrun simctl list devices available` shows an Apple TV, `gh auth status` is signed in and `claude --version` prints a version.

## M1 Clean upstream build

Run the bootstrap. Build the untouched `Swiftfin tvOS` scheme and run it in the Simulator. Add the Gratis server and sign in.

Done when a title plays in the Simulator from the Gratis server. This proves the toolchain and the server before any Gratis change exists. Record the exact build command that worked in `CLAUDE.md`.

## M2 Identity

- Display name Gratis.
- Bundle identifier `com.daylinrockwood.gratis`.
- App icon and Top Shelf image from the source art, in every required size.
- Gratis theme as the default, acid on ink, with ink on anything drawn over acid.
- Splash and settings carry `A Daylin Rockwood Brand`. Settings credits Jellyfin and Swiftfin.
- No Jellyfin or Swiftfin name or logo left on the home screen, the icon or the sign in flow.

Done when the app installs on a real Apple TV as Gratis and a walk through every screen shows no purple accent and no upstream branding.

## M3 Server preset

A fresh install connects to the Gratis server by itself and opens the sign in screen. If the server cannot be reached, the server screen opens with the address filled in. Quick Connect stays available so nobody types a password with a remote.

Done when a deleted and reinstalled app reaches sign in with no typing.

## M4 Playback

- Check how the library plays on Apple TV. Sample films and episodes across the codecs in the library and note which play directly and which transcode.
- Skip button for intros, recaps and credits that returns on any remote press.
- Credits skip on episodes. Films keep their credits and offer Skip.
- English subtitles follow the server's choice on each episode.

Done when the samples play on the real Apple TV with correct audio, subtitles and skip behaviour, and the results are written into `GRATIS.md`.

## M5 Home

- Home rows come from the server so the Apple TV matches the other Gratis devices.
- A banner of wide spotlight cards tops the home screen.
- The selected banner card plays its trailer muted after a short pause, then returns to the still.

The Android TV patches for rows, banner and trailers are the reference for the server contract. Ask Daylin for them before starting this milestone.

Done when the home screen on the Apple TV shows the same rows in the same order as the Android TV app for the same account.

## M6 TestFlight

Create the app record, upload a tvOS build and install it from TestFlight on the Apple TV. This needs Daylin's go ahead in the session.

Done when the TestFlight build runs on the Apple TV and signs in.

## M7 iPhone and iPad

Repeat M2 to M5 for the `Swiftfin` scheme. Most of the theme and all of the networking are shared, so this is mainly artwork, layout checks and playback tests.

## Later

- Mac, by offering the iPad app on Apple silicon or by a Catalyst build.
- A public listing, if Daylin decides to submit one.
