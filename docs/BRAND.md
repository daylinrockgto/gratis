# Brand

These rules apply to every Gratis client. They come from the logo and from the web theme already in use.

## Colours

| Token | Value | Use |
| --- | --- | --- |
| Acid | `#C8FF00` | The only accent. Focus, progress, primary buttons |
| Ink | `#080A08` | Page background. Also text and icons that sit on acid |
| Charcoal low | `#161A16` | Cards and panels |
| Charcoal high | `#373F39` | Raised surfaces and gradients |
| Text | `#EEF3E8` | Body text on dark |
| Muted | `#93A08F` | Secondary text |

White on acid has a contrast of about 1.2 to 1 and reads as empty. Anything drawn on acid uses ink, which is about 17 to 1. Check badges, counts and button labels for this on every platform.

## Names

- The app is called Gratis everywhere a person can see a name.
- The maker line is `A Daylin Rockwood Brand`. It appears on the splash screen and in settings.
- Jellyfin and Swiftfin are credited in settings. Their names and logos are not used as the app's own name, icon or artwork.

## Artwork

Source art is a set of 2000 by 2000 PNG files, an icon only mark and a lockup for dark backgrounds. The files are kept outside this repo. Ask Daylin for them before generating icons. Do not redraw or approximate the logo.

Apple TV needs layered artwork. The app icon is a layered image in small and large sizes, and the Top Shelf image has a standard and a wide size. Generate every size from the source PNG files.

## Parity

The Android TV and Roku apps define how Gratis behaves. The Apple apps match them unless a platform convention says otherwise.

- Gratis theme by default, acid on ink.
- The app connects to the Gratis server by itself on first launch and goes to sign in.
- Home rows come from the server, so every device shows the same rows in the same order.
- A banner of wide spotlight cards tops the home screen. The selected card plays its trailer muted after a short pause.
- A Skip button appears during intros, recaps and credits and returns on any remote press.
- Credits are skipped on episodes so the next one starts. Films keep their credits and offer Skip.
- English subtitles follow the server's choice for each episode.
