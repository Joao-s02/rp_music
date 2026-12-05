# Contributing to RP Music

You can help by testing a release on your device, improving the documentation, or contributing code. Please read the [Code of Conduct](CODE_OF_CONDUCT.md) before participating.

## Report a bug or suggest a feature

Search the [existing issues](https://github.com/Joao-s02/rp_music/issues) first. If someone has already reported the problem, add any details that could help reproduce it. For a new issue, [choose a template](https://github.com/Joao-s02/rp_music/issues/new/choose).

If the issue could expose data or compromise the app, follow the [security policy](SECURITY.md) to report it privately.

## Contribute code

1. For a major feature, discuss the problem it solves before starting. RP Music lets people listen to their local music on Android and Windows without an account.
2. Fork the repository and create a descriptive branch from an up-to-date `main`, such as `fix/queue-order`.
3. Follow the [build guide](docs/COMPILACION.md). The interface uses Flutter and Dart. The Mixer also uses Rust.
4. Keep each change focused on one issue and add a test when possible. Preserve existing user preferences, playlists, and listening statistics.
5. Run the relevant checks below and open a pull request targeting `main`. Describe what you tested, which platforms you used, and what still needs testing.

### Local checks

With Flutter installed, run these commands from the project root.

```sh
flutter pub get
flutter analyze
flutter test
```

If you changed the Mixer, also run its Rust tests.

```sh
cargo test --locked --manifest-path native/rp_mixer/Cargo.toml
```

For playback changes, test pausing, skipping tracks, and background playback. For interface changes, check readability and include screenshots when useful. Remove personal information from screenshots before sharing them.

## Before submitting

- Exclude keys, signing files, build artifacts, personal music libraries, and local configuration files.
- Only contribute code and assets you have the right to share. RP Music's own code is licensed under [GPL-3.0-or-later](LICENSE).
- If you add a dependency, explain why and review the [third-party notices](THIRD_PARTY_NOTICES.md), [source distribution guide](docs/DISTRIBUCION-FUENTE.md), and [branding terms](BRANDING.md).
- Leave version numbering, signing, and release publication to the project maintainer.
