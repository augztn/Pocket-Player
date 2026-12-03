# Pocket Player

Pocket Player is a cross-platform local music player built with Flutter and the PAC audio engine.

## Target platforms

- Android
- iOS
- Windows
- macOS
- Linux

These are first-build targets. A platform is not considered playback-ready until its output backend, lifecycle behavior, and device tests are implemented and verified.

## Architecture

- **Flutter / Dart** — application UI, navigation, library, playlists, queue, settings, and presentation state.
- **PAC / Rust** — decoding, PCM contracts and conversion, DSP primitives, resampling, and output-format planning.
- **Native output adapters** — platform-specific audio device lifecycle and scheduling:
  - Android: Kotlin / JNI / AudioTrack
  - iOS: Swift / Core Audio
  - Windows: WASAPI
  - macOS: Core Audio
  - Linux: PipeWire, with ALSA fallback where supported

The application owns queue and playback presentation state. PAC is an audio engine, not a second queue authority. PCM processing stays on native workers; audio buffers do not travel through Flutter method channels.

## Repository status

This repository is at its initial scaffold stage. Playback is not yet implemented in this repository. The PAC source is being separated from PocketLink with its original license and third-party notices preserved. Android is the first integration target because the current PAC production output path is Android-specific.

## Development prerequisites

- Flutter stable with desktop and mobile toolchains enabled
- Rust 1.85 or newer
- Platform SDKs/toolchains for each target

## License

Pocket Player and the PAC-derived components in this repository are distributed under **GPL-3.0-only**, subject to the retained third-party licenses recorded in `THIRD_PARTY_NOTICES.md`.

See [LICENSE](LICENSE).

## Design references

The interface will use original Pocket Player components and assets. Mochy Music and Retro Music Player are visual references only; their source code, assets, icons, and branding are not copied into this project.
