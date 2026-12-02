# Gratis

Gratis is Daylin Rockwood's streaming brand. It runs on a self-hosted Jellyfin server and ships its own branded client apps.

This repo is the hub. It holds the plan, the brand rules, the Apple setup steps and the bootstrap script that creates the Apple app repo. App code lives in the platform repos below.

## Repo map

| Repo | Role | State |
| --- | --- | --- |
| `gratis` | Hub. Docs, brand, bootstrap, cross-platform decisions | Active |
| `gratis-app-tvOS` | The Apple app. One Xcode project that builds tvOS, iPhone and iPad | Empty until `apple/bootstrap.sh` runs on the Mac |
| `gratis-app-ios` | Pointer only. iPhone builds from the Apple app repo | Parked |
| `gratis-app-iPadOS` | Pointer only. iPad builds from the Apple app repo | Parked |
| `gratis-app-macOS` | Pointer only. Mac comes later from the same project | Parked |
| `daylinrockgto-gratis-app-android--tv` | Android TV and Fire TV app | Parked until the Apple apps ship |

## Start here

1. Read `docs/ARCHITECTURE.md` for how the pieces fit.
2. Follow `docs/APPLE-SETUP.md` to prepare the Mac and the Apple accounts.
3. Run `apple/bootstrap.sh` on the Mac to create the Apple app repo.
4. Work the list in `docs/TVOS-ROADMAP.md`.

## Docs

- `docs/ARCHITECTURE.md` explains the fork strategy and the branch model.
- `docs/APPLE-SETUP.md` lists what a person must do by hand and what Claude Code can do.
- `docs/TVOS-ROADMAP.md` is the ordered build plan for the Apple TV app.
- `docs/DISTRIBUTION.md` covers TestFlight, the App Store and the review rules that apply.
- `docs/BRAND.md` holds the colours, names and parity rules every Gratis client follows.
