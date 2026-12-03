# Gratis

Gratis is Daylin Rockwood's streaming brand. It runs on a self-hosted Jellyfin server and ships its own branded client apps.

This repo is the hub. It holds the plan, the brand rules, the Apple setup steps and the bootstrap script that creates the Apple app repo. App code lives in the platform repos below.

## Repo map

| Repo | Role | State |
| --- | --- | --- |
| `gratis` | Hub. Docs, brand, bootstrap, cross-platform decisions | Active |
| `gratis-app-tvOS` | The Apple app. One Xcode project that builds tvOS, iPhone and iPad | Active. A fork of Swiftfin 1.7.1, created by the bootstrap on 2026-12-02. All current work is here |
| `gratis-app-ios` | Pointer only. iPhone builds from the Apple app repo | Parked |
| `gratis-app-iPadOS` | Pointer only. iPad builds from the Apple app repo | Parked |
| `gratis-app-macOS` | Pointer only. Mac comes later from the same project | Parked |
| `daylinrockgto-gratis-app-android--tv` | Android TV and Fire TV app | Parked until the Apple apps ship |

## Status

As of 2026-12-03 the Apple TV app builds, installs on a real Apple TV as Gratis, connects to the Gratis server by itself and plays the library.

- Milestones M0 to M3 are done. One M2 check, the Top Shelf image, still needs a person at the TV.
- M4 Playback is built and was checked on the Apple TV from the Mac. It stays open until a person has done the checks that need the remote, the TV and the receiver.
- M5 Home has not started. It waits for M4 to close.

`docs/TVOS-ROADMAP.md` has a status line for every milestone. The detail is in `GRATIS.md` in the Apple app repo.

## Start here

1. Read `docs/ARCHITECTURE.md` for how the pieces fit.
2. Read `docs/TVOS-ROADMAP.md` for what is done and what is next.
3. Work in the Apple app repo. Its `CLAUDE.md` has the build command and its `GRATIS.md` records every change against upstream.

The Mac setup and the bootstrap are finished. `docs/APPLE-SETUP.md` and `apple/bootstrap.sh` are kept for setting up another Mac. The bootstrap stops without changing anything now that the Apple app repo has commits.

## Docs

- `docs/ARCHITECTURE.md` explains the fork strategy and the branch model.
- `docs/APPLE-SETUP.md` lists what a person must do by hand and what Claude Code can do on a new Mac.
- `docs/TVOS-ROADMAP.md` is the ordered build plan for the Apple TV app, with the status of each milestone.
- `docs/DISTRIBUTION.md` covers TestFlight, the App Store and the review rules that apply.
- `docs/BRAND.md` holds the colours, names and parity rules every Gratis client follows.
