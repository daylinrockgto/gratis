# Apple setup

Apple apps can only be built on a Mac. This page lists what the Mac needs, what a person must do by hand, and what Claude Code does after that.

## What the Mac needs

- Apple silicon and a current macOS.
- Xcode 27.1 or a newer 27 release. Upstream Swiftfin builds with 27.1, so match it unless a build fails.
- The tvOS platform inside Xcode. Add the iOS platform when iPhone and iPad work starts.
- Homebrew, the GitHub CLI and Claude Code.
- About 40 GB of free disk for Xcode, the simulators and build output.
- Memory headroom. A Swift build of this size wants most of a 16 GB machine, so quit other heavy apps before building.

## Steps only Daylin can do

These need an Apple Account password, a two-factor code or a GitHub sign in.

1. Install Xcode from the Mac App Store and open it once so it finishes its first run.
2. Add the tvOS platform. In Terminal run `xcodebuild -downloadPlatform tvOS`.
3. Point the command line tools at Xcode with `sudo xcode-select -s /Applications/Xcode.app` and accept the licence with `sudo xcodebuild -license accept`.
4. In Xcode open Settings, then Accounts, and add the Apple Account that holds the developer membership.
5. Copy the Team ID from the membership page at developer.apple.com. It is ten characters.
6. Sign in at developer.apple.com and at appstoreconnect.apple.com and accept any agreement waiting there. Uploads fail until those are accepted.
7. Install the GitHub CLI with `brew install gh`, then run `gh auth login -s workflow` and finish in the browser. The `workflow` scope is needed because the upstream history contains GitHub workflow files.
8. Install Claude Code with `curl -fsSL https://claude.ai/install.sh | bash`, open a new terminal, run `claude` and sign in.
9. Pair the Apple TV. Put the Apple TV and the Mac on the same network. On the Apple TV open Settings, Remotes and Devices, Remote App and Devices. In Xcode open Window, Devices and Simulators and pair it with the code on the TV.

## Steps Claude Code does

1. Clone this hub repo on the Mac.
2. Run `apple/bootstrap.sh`. It clones upstream Swiftfin, points `origin` at the empty Apple app repo, copies in the Gratis instructions, installs the build tools and pushes.
3. Write `XcodeConfig/DevelopmentTeam.xcconfig` with the Team ID and the bundle identifier. That file is ignored by git.
4. Fill in `CLAUDE.local.md` with the server address.
5. Build the `Swiftfin tvOS` scheme for the Simulator and run it.
6. Start on `docs/TVOS-ROADMAP.md`.

## Running the bootstrap

```sh
git clone https://github.com/daylinrockgto/gratis.git ~/Developer/gratis-hub
bash ~/Developer/gratis-hub/apple/bootstrap.sh
```

The script stops without changing anything if the Apple app repo already has commits or the target folder already exists.

## Working when away from the Mac

- Over SSH, change into the Apple app folder and run `claude`.
- Or start `claude remote-control` in that folder on the Mac, then open the session at claude.ai/code or in the Claude mobile app.
- Claude Code can look at the Simulator with `xcrun simctl io booted screenshot <file>.png`, so it can check its own work without a person watching the screen.
- A real Apple TV still needs a person in the room for the first pairing and for judging playback on the television.
