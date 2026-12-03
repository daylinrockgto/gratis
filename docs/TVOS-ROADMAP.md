# Apple TV roadmap

Work the milestones in order. Each one ends with something that runs. Do not start a milestone until the one before it is checked on screen.

## Status on 2026-12-03

| Milestone | Status |
| --- | --- |
| M0 Machine ready | Done |
| M1 Clean upstream build | Done |
| M2 Identity | Done, with one check owed |
| M3 Server preset | Done |
| M4 Playback | Built. Open until the in-person checks pass |
| M5 Home | Not started. Waits for M4 |
| M6 TestFlight | Not started |
| M7 iPhone and iPad | Not started |

Done means it was built and run. Where something was checked in the Simulator only, or from the Mac with nobody watching the TV, the status line under the milestone says so. `GRATIS.md` in the Apple app repo holds the detail and is the source of truth.

## M0 Machine ready

The steps in `APPLE-SETUP.md` are done.

Done when `xcodebuild -version` prints a 27 release, `xcrun simctl list devices available` shows an Apple TV, `gh auth status` is signed in and `claude --version` prints a version.

**Status: done on 2026-12-02.** Xcode 27.2.

## M1 Clean upstream build

Run the bootstrap. Build the untouched `Swiftfin tvOS` scheme and run it in the Simulator. Add the Gratis server and sign in.

Done when a title plays in the Simulator from the Gratis server. This proves the toolchain and the server before any Gratis change exists. Record the exact build command that worked in `CLAUDE.md`.

**Status: done on 2026-12-02.** The bootstrap ran, the fork sits on Swiftfin 1.7.1 and the build command is in the Apple app repo's `CLAUDE.md`.

## M2 Identity

- Display name Gratis.
- Bundle identifier `com.daylinrockwood.gratis`.
- App icon and Top Shelf image from the source art, in every required size.
- Gratis theme as the default, acid on ink, with ink on anything drawn over acid.
- Splash and settings carry `A Daylin Rockwood Brand`. Settings credits Jellyfin and Swiftfin.
- No Jellyfin or Swiftfin name or logo left on the home screen, the icon or the sign in flow.

Done when the app installs on a real Apple TV as Gratis and a walk through every screen shows no purple accent and no upstream branding.

**Status: done on 2026-12-02, with one check owed.** The app installs on a real Apple TV as Gratis with the Gratis icon. The walk through every screen was done in the Simulator. Owed: nobody has yet seen the Top Shelf image with Gratis focused on the tvOS home screen. Strings in languages other than English still name upstream.

## M3 Server preset

A fresh install connects to the Gratis server by itself and opens the sign in screen. If the server cannot be reached, the server screen opens with the address filled in. Quick Connect stays available so nobody types a password with a remote.

Done when a deleted and reinstalled app reaches sign in with no typing.

**Status: done on 2026-12-02.** Checked on a real Apple TV. The unreachable server path was checked in the Simulator only.

## M4 Playback

- Check how the library plays on Apple TV. Sample films and episodes across the codecs in the library and note which play directly and which transcode.
- Skip button for intros, recaps and credits that returns on any remote press.
- Credits skip on episodes. Films keep their credits and offer Skip.
- English subtitles follow the server's choice on each episode.

Done when the samples play on the real Apple TV with correct audio, subtitles and skip behaviour, and the results are written into `GRATIS.md`.

**Status: built, not closed.** Checked on the real Apple TV on 2026-12-02 and 2026-12-03, driven from the Mac. Nobody watched the TV, listened to it or held the remote, so none of it counts as seen by a person yet.

- Twenty format samples play. 17 play directly and 3 transcode.
- Skip, credits into the next episode and server subtitles behave as designed by the player's own report.
- A freeze after Skip and a jump back was found and fixed.
- Decided on 2026-12-03: Play/Pause with the controls hidden pauses on the first press and brings the controls up, as the Android TV app does. Built and checked from the Mac.

M4 closes when the eight checks under Needs a person in `GRATIS.md` pass on the Apple TV with a real remote. They cover focus on the Skip button, Dolby Vision on the TV, Atmos on the receiver, how each format looks and sounds, the wait at the start of an item, and the Top Shelf image, which is the check owed from M2.

## M5 Home

- Home rows come from the server so the Apple TV matches the other Gratis devices.
- A banner of wide spotlight cards tops the home screen.
- The selected banner card plays its trailer muted after a short pause, then returns to the still.

The Android TV patches for rows, banner and trailers are the reference for the server contract. Daylin supplied them on 2026-12-03. They are kept on the Mac outside every repo, because the bundle holds private addresses. Nothing from it goes into a public repo.

Done when the home screen on the Apple TV shows the same rows in the same order as the Android TV app for the same account.

**Status: not started.** A plan was written on 2026-12-03 and is kept with the patches. No code and no branch until Daylin says M4 is closed.

## M6 TestFlight

Create the app record, upload a tvOS build and install it from TestFlight on the Apple TV. This needs Daylin's go ahead in the session.

Done when the TestFlight build runs on the Apple TV and signs in.

**Status: not started.**

## M7 iPhone and iPad

Repeat M2 to M5 for the `Swiftfin` scheme. Most of the theme and all of the networking are shared, so this is mainly artwork, layout checks and playback tests.

**Status: not started.** The `Swiftfin` scheme is built for the Simulator whenever shared code changes, so it still compiles. It has not been run or branded beyond what the shared code gives it.

## Later

- Mac, by offering the iPad app on Apple silicon or by a Catalyst build.
- A public listing, if Daylin decides to submit one.
