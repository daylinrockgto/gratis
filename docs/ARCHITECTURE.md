# Architecture

## The model

Gratis clients are forks. Each one starts from the official Jellyfin client for its platform and adds Gratis changes. The Android TV and Roku apps already work this way. The Apple apps follow the same model.

| Platform | Upstream | Language | Where the Gratis version lives |
| --- | --- | --- | --- |
| Apple TV, iPhone, iPad | `jellyfin/Swiftfin` | Swift, SwiftUI | `gratis-app-tvOS` |
| Android TV, Fire TV | `jellyfin/jellyfin-androidtv` | Kotlin | Local patch series today, `daylinrockgto-gratis-app-android--tv` later |
| Roku | `jellyfin/jellyfin-roku` | BrightScript | Local patch series |

## Why one Apple repo

Swiftfin is one Xcode project. It has a `Swiftfin` scheme for iPhone and iPad, a `Swiftfin tvOS` scheme for Apple TV, and a `Shared` folder both use. The theme, the networking, the view models and most of the views sit in `Shared`.

Splitting that across one repo per operating system would mean three copies of the same code, three merges for every upstream release, and three places for each brand fix. One repo keeps a brand change to one commit and an upstream update to one merge.

iPhone and iPad are also a single app on the App Store. One binary covers both, so they cannot be two products.

The Mac is not a target in Swiftfin today. The likely route is to offer the iPad app on Apple silicon Macs, which needs a build setting change and testing. That is a later decision.

So `gratis-app-tvOS` holds the whole Apple app. Its name reflects the first platform to ship. Renaming it on GitHub later keeps history, issues and redirects.

## Branch model in the Apple app repo

- `main` is the Gratis app. It starts at an upstream release tag and carries Gratis commits on top.
- The `upstream` remote points at `jellyfin/Swiftfin`. Its push address is disabled.
- The base release is recorded in `GRATIS.md` at the repo root.
- Feature work happens on short branches off `main` and merges back when the tvOS build runs.

## Taking an upstream release

1. `git fetch upstream --tags`
2. `git merge <new tag>` on a branch off `main`
3. Resolve conflicts. `GRATIS.md` lists every upstream file Gratis touched, so start there.
4. Build both schemes. Run the tvOS app in the Simulator.
5. Update the base release in `GRATIS.md` and merge.

## Keeping merges cheap

- Put new Gratis code in new files. A new file never conflicts.
- Touch an upstream file only where a hook is needed, and keep the edit small.
- Do not rename the Xcode project, the targets, the schemes or the folders. Change the display name, the bundle identifier and the artwork instead.
- Record each touched upstream file in `GRATIS.md` with one line on why.

## Licence

Swiftfin is under the Mozilla Public License 2.0. Modified upstream files stay under that licence with their headers intact, and the source for a distributed build must be available to the people who receive it. A public repo meets that. Keep the credit to Jellyfin and Swiftfin inside the app.

## Bundle identifier

`com.daylinrockwood.gratis` on every Apple platform. Using one identifier lets a single App Store Connect record carry the tvOS, iPhone and iPad versions together.
