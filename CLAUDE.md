# Gratis hub

This repo is the hub for the Gratis client apps. It holds docs, brand rules and the bootstrap for the Apple app. It holds no app code.

## What Gratis is

Gratis is a branded front end for a self-hosted Jellyfin server. Jellyfin stays the server. It owns accounts, libraries, transcoding, subtitles and watch history. Every Gratis client is a fork of the official Jellyfin client for that platform with Gratis changes on top. Nothing here is written from scratch and nothing replaces Jellyfin.

## Repo map

- `gratis` is this hub.
- `gratis-app-tvOS` is the Apple app. It is a fork of `jellyfin/Swiftfin` and builds tvOS, iPhone and iPad from one Xcode project. The bootstrap created it on 2026-12-02 and all app work happens there.
- `gratis-app-ios`, `gratis-app-iPadOS` and `gratis-app-macOS` are parked pointers. Do not add code to them.
- `daylinrockgto-gratis-app-android--tv` is the Android TV app. It waits until the Apple apps ship.

## Current focus

The Apple TV app. Read `docs/TVOS-ROADMAP.md` before planning work. iPhone, iPad and Mac follow from the same project. Android TV and Google Play come last.

## Rules

- Every repo here is public. Never commit a secret, a signing key, a password, an Apple Team ID, a provisioning profile, an App Store Connect key, a server address, a private IP or a person's name.
- Private values live in `CLAUDE.local.md` inside each clone. That file is ignored by git.
- Never open a pull request or an issue against any `jellyfin` repo. Never push to an upstream remote.
- Never upload a build to TestFlight or App Store Connect unless Daylin asks for that upload in the current session.
- Never change the Gratis server from a client repo. Server work has its own project.
- Do not use em dashes in docs, comments or commit messages. Keep prose plain and direct.
- State what was verified and what was not. Do not report a build as working unless it was built and run.

## Working in this repo

- Docs are Markdown. Keep each file short and current. Update a doc in the same commit as the decision that changes it.
- `apple/bootstrap.sh` created the Apple app repo and is kept for reference. Test any change to it with `GRATIS_TEST=1` against a scratch remote before committing.
- `apple/overlay/` holds the files the bootstrap copies into the Apple app repo. After the bootstrap has run, the copies in the Apple app repo are the live ones. Edit those and leave the overlay as the starting template.

## Pointers

- Architecture and branch model @docs/ARCHITECTURE.md
- Brand rules @docs/BRAND.md
