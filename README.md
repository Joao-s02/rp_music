<div align="center">

# RP Music

🌐 **English** | [Español](README.es.md)

**Your music. Your rules.**

A free, open-source local music player for **Android** *(Windows version paused indefinitely)*.

[![Android Latest Release](https://img.shields.io/github/v/release/Joao-s02/rp_music?style=for-the-badge&logo=android&logoColor=white&label=Android&color=3DDC84)](https://github.com/Joao-s02/rp_music/releases/latest)
[![Windows Last Release (Paused)](https://img.shields.io/badge/Windows-v0.7.2%20(Paused)-0078D6?style=for-the-badge&logo=windows&logoColor=white)](https://github.com/Joao-s02/rp_music/releases/tag/v0.7.2)
[![Watch the trailer](https://img.shields.io/badge/Trailer-YouTube-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://youtu.be/lobwRKtXv-M)

[User guide (Spanish)](docs/USO.md) · [All releases](https://github.com/Joao-s02/rp_music/releases)

<br>

<img src="docs/screenshots/rp-EN.webp" alt="RP Music on desktop and mobile" width="820">

</div>

---

Play the music you already have on your phone or PC. Fine-tune the transition between two tracks, follow along with synced lyrics, and look back at the artists you listened to throughout the year. You can listen offline without an account.

## Screenshots

| Player & Synced Lyrics | Mixer & Daily Mix | Stats & RP Rewind |
| :---: | :---: | :---: |
| <img src="docs/screenshots/player-lyrics-EN.webp" alt="Immersive Player and Live Synced Lyrics" width="260"> | <img src="docs/screenshots/mixer-mix-EN.webp" alt="Smooth Mixes and Daily Mix" width="260"> | <img src="docs/screenshots/stats-Rewind-EN.webp" alt="Listening Stats and RP Rewind" width="260"> |

## Download and install

> [!NOTE]
> **Windows version paused indefinitely:** Development and upcoming releases are focused exclusively on **Android**. Starting from the next version after `v0.7.2`, new releases will only include Android packages.

### Android (Latest release)

[![Android Latest Release](https://img.shields.io/github/v/release/Joao-s02/rp_music?style=for-the-badge&logo=android&logoColor=white&label=Android%20Latest&color=3DDC84)](https://github.com/Joao-s02/rp_music/releases/latest)

Choose an APK from the **[latest Android release](https://github.com/Joao-s02/rp_music/releases/latest)**. RP Music is currently in beta.

| Platform | File | Installation |
| --- | --- | --- |
| Android ARM64 | `*-android-arm64.apk` | Choose this smaller download if your device uses ARM64. Open the APK to install it. |
| Android universal | `*-android.apk` | Open this APK if you're unsure which architecture your phone uses. |

To update on Android, install the new APK over the existing version.

### Windows (Paused — Last available release: `v0.7.2`)

[![Windows Last Release (Paused)](https://img.shields.io/badge/Windows-v0.7.2%20(Paused)-0078D6?style=for-the-badge&logo=windows&logoColor=white)](https://github.com/Joao-s02/rp_music/releases/tag/v0.7.2)

| Platform | File | Installation |
| --- | --- | --- |
| Windows x64 | `RP-Music-0.7.2-windows-x64.zip` | Download from **[v0.7.2](https://github.com/Joao-s02/rp_music/releases/tag/v0.7.2)**, extract the entire archive, and run `rp_music.exe`. |

To verify any download, compare its SHA-256 hash with the entry in `SHA256SUMS.txt` on the corresponding release page.

## Explore your collection

- **Library.** Browse songs, albums, artists, folders, and playlists. Choose which folders to scan and set a minimum track length.
- **Daily Mix.** Rediscover songs from your collection. Tap a cover in the collage to start with that track, or save the mix as a playlist before it changes.
- **Editable queue.** See what's next even when shuffle is on. Reorder tracks, shuffle the queue, or lock the order to prevent accidental changes.

## Shape each transition

Use the **Mixer** to choose how one song flows into the next. Open the queue, tap the control between two tracks, and drag the waveforms to set when the second track comes in. Adjust the crossfade and preview the transition on a loop before saving it.

RP remembers the mix for that pair of tracks in that order. You can also fine-tune your sound with the basic or advanced equalizer and use ReplayGain to even out volume differences between supported tracks.

## Make the player your own

- **Synced lyrics** with four styles and progressive highlighting when word timings are available.
- **Themes and colors** including Liquid Glass, AMOLED mode, and colors that adapt to the cover art.
- **Appearance settings** to resize the interface and turn off animations.
- **Android widgets** for playback control *(and **Windows keyboard shortcuts** in the `v0.7.2` Windows release)*.

## Your listening history

See your listening time by day, week, or month, along with your top songs, favorite artists, and listening streaks. You can export your stats from Settings and restore them on another device.

**RP Rewind** turns your most-played music of the year into a recap you can share. When available, it will reflect the listening history RP has recorded on your device.

## Privacy and offline playback

Playback, Mixer analysis, and listening stats all run on your device. RP Music has no streaming catalog. Optional features such as checking for updates and opening external links require an internet connection.

## Contribute

Found a bug or have an idea? [Open an issue](https://github.com/Joao-s02/rp_music/issues). For bug reports, include your RP Music version, operating system, and steps to reproduce the problem.

RP Music uses **Flutter and Dart**, with **Rust** for audio analysis in the Mixer. To contribute code, start with the [build guide](docs/COMPILACION.md) and [project documentation](docs/README.md), both in Spanish.

Developed by [Joao-s02](https://github.com/Joao-s02). Thanks to [Santander2023](https://github.com/Santander2023) and [jhon-mvp25X](https://github.com/jhon-mvp25X) for testing RP Music on Android.

## License

RP Music's own code is licensed under the [GNU GPL version 3 or later](LICENSE) (`GPL-3.0-or-later`). Third-party dependencies and assets retain their respective licenses.

[Third-party notices](THIRD_PARTY_NOTICES.md) · [Brand guidelines](BRANDING.md) · [Source distribution](docs/DISTRIBUCION-FUENTE.md)
