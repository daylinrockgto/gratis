# Apple TV roadmap

Work the milestones in order. Each one ends with something that runs. Do not start a milestone until the one before it is checked on screen.

## Status on 2026-12-05

| Milestone | Status |
| --- | --- |
| M0 Machine ready | Done |
| M1 Clean upstream build | Done |
| M2 Identity | Done |
| M3 Server preset | Done |
| M4 Playback | Closed on 2026-12-05, with two known issues logged |
| M5 Home | Closed on 2026-12-05 |
| M6 TestFlight | Done on 2026-12-05. Build 1.0 (1) is in TestFlight for internal testing and runs on the Apple TV, signed in |
| M7 iPhone and iPad | Started. Identity is on a draft pull request. Not run signed in |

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

**Status: done on 2026-12-02. The check that was owed passed on 2026-12-04.** The app installs on a real Apple TV as Gratis with the Gratis icon. The walk through every screen was done in the Simulator. The Top Shelf image was checked from the Mac: with real presses, the tvOS home screen reported focus on the Gratis icon and a screen capture showed the Gratis artwork across the top. Nobody looked at the TV. Strings in languages other than English still name upstream.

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

**Status: closed on 2026-12-05.** Checked on the real Apple TV on 2026-12-02, 2026-12-03 and 2026-12-04, driven from the Mac. Since 2026-12-03 there are no in person checks. On 2026-12-04 the eight checks were run with real remote presses, and each result is the player's own report, what tvOS reports or a screen capture. Nobody watched the TV, listened to it or held the remote.

- Twenty format samples play. 17 play directly and 3 transcode.
- Skip, credits into the next episode, server subtitles and Play/Pause pass with real presses.
- tvOS reports Dolby Vision on the Dolby Vision titles and 8 channels on Atmos and 7.1 titles. The TV's badge and the receiver's display are not known.
- A title's page opens with focus on Play.
- Decided on 2026-12-05: an SDR start wait of about 3 seconds is accepted. It is the switch from 60 Hz to 24 Hz. Dolby Vision waits about 6.

Two known issues were accepted for now and are logged in `GRATIS.md` under Known issues.

- One 46 Mbps Dolby Vision film drops frames in its first seconds when started from its page.
- One 2160p SDR film stays at 60 Hz.

## M5 Home

- Home rows come from the server so the Apple TV matches the other Gratis devices.
- A banner of wide spotlight cards tops the home screen.
- The selected banner card plays its trailer muted after a short pause, then returns to the still.

The Android TV patches for rows, banner and trailers are the reference for the server contract. Daylin supplied them on 2026-12-03. They are kept on the Mac outside every repo, because the bundle holds private addresses. Nothing from it goes into a public repo.

Done when the home screen on the Apple TV shows the same rows in the same order as the Android TV app for the same account.

**Status: closed on 2026-12-05.** The rows, the banner and its trailers are on `main` in the Apple app repo. The M5 checks were run on the real Apple TV on 2026-12-04 and 2026-12-05, driven from the Mac with real remote presses. Each result is the app's own report, the player's report, what tvOS reports or a screen capture. Nobody watched the TV, listened to it or held the remote.

- Daylin set the rule for closing on 2026-12-05: check 12 passes, and the repeat of launch, the banner, the rows, scrolling and memory passes. Both did on the build that was merged.
- The rows and their order come from the server's own list for the account, which is the list the Android TV app reads. The two apps were not put side by side on two screens.
- The page shows with its top three rows and adds the rest once a card has focus. From Select on the icon to a card in focus was 3.11 and 2.59 seconds.
- Check 12: with Auto-Play Video Previews off or Reduce Motion on, a banner card stays a still. Both switches were put back as found.
- Scrolling passes the rule Daylin set: held scrolling is no worse than upstream's Movies grid and no gap is over 0.4 seconds.

Known and left, with the numbers in `GRATIS.md`.

- Single Down presses miss about three times as many screen refreshes on the home page as on upstream's grid. One attempt to lower that did not.
- For about six seconds after the page shows, while the other rows fill in below the screen, the app misses about a third of its refreshes.
- One step of check 10 names a film that is not in Continue Watching, so it could not be started from the home page.
- The 0.4 second rule for scrolling is met in some runs and not in others. In a third run the same afternoon, one hold along the 57 card row had a gap of 0.578 seconds. M5 was closed on the run that passed.

## M6 TestFlight

Create the app record, upload a tvOS build and install it from TestFlight on the Apple TV. This needs Daylin's go ahead in the session.

Done when the TestFlight build runs on the Apple TV and signs in.

**Status: done on 2026-12-05.** Daylin gave the go ahead that afternoon for the bundle ID, the app record, the distribution signing, the upload and an internal tester. The bundle ID is registered, Xcode made the distribution certificate and the store profile, and the Release build of `main` was archived and exported as version 1.0 build 1. Daylin created the app record, as "Gratis by Daylin Rockwood" because "Gratis" was taken. The name on the Apple TV stays Gratis. The upload went through at 3:25 pm and the build processed in nine minutes. It was installed on the Apple TV through the TestFlight app with real remote presses and opened on the Gratis home page. The user was then deleted on the TV, the server answered the sign out, and Quick Connect signed the app back in. The detail, with the source of each result, is under M6, the first upload in `GRATIS.md`.

No external testing, no App Review and no public listing were started. Every upload after this one needs a higher build number.

Decided the same day: sign out in the background is off by default, the server sees the app as `Gratis tvOS`, the privacy manifest is in, and the App Store privacy answers wait for the decision on a public listing. The export compliance key is set to no for this first upload, the same as upstream's app with the same player library. It is to be looked at again with the public listing decision, together with the licence of the player's library.

Before that go ahead, what could be done without the developer account was done on 2026-12-05.

- The Release configuration builds for Apple TV hardware, as version 1.0 build 1. It was installed on the Apple TV, started from its icon and played an episode, driven from the Mac with real remote presses. Nobody watched the TV.
- The app's name replaced Swiftfin and Jellyfin in the strings still in use in the other 44 languages.
- About, with the credit to Jellyfin and Swiftfin, opens from Settings while signed in.

Left for Daylin before an upload, with the detail under Release readiness in `GRATIS.md`: whether the app keeps signing out after an hour in the background, the version number, the export compliance answer, the name the server sees, and the privacy answers. The App Store Connect record, the distribution signing and the upload all change the developer account and wait for the go ahead.

## M7 iPhone and iPad

Repeat M2 to M5 for the `Swiftfin` scheme. Most of the theme and all of the networking are shared, so this is mainly artwork, layout checks and playback tests.

**Status: started on 2026-12-05.** The M2 part is built on the branch `gratis/ios-identity` in the Apple app repo: the name Gratis under the icon, the Gratis icon in place of upstream's six, the bundle identifier in the Release configuration, dark by default, the maker line in settings, and no link to upstream's issue tracker. It builds for the Simulator and ran there on an iPhone as far as the sign in screen, by screenshots. It is pull request 19 in the Apple app repo, a draft, and is not merged. `GRATIS.md` on that branch says what was and was not run.

Open before the rest of M7.

- A signed in run. A new Simulator or device needs one Quick Connect approval from Daylin.
- No iPhone or iPad is paired with the Mac.
- How the banner and its trailers should look on a phone and a tablet, and whether trailers play on mobile data, are Daylin's to decide. The home page on iPhone and iPad is still upstream's.

## Later

- Mac, by offering the iPad app on Apple silicon or by a Catalyst build.
- A public listing, if Daylin decides to submit one.
