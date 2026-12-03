# Pocket Player

Pocket Player is a cross-platform local music player built with Flutter and the PAC audio engine.

## First-build platform targets

- Android
- iOS
- Windows
- macOS
- Linux

These are build targets, not a claim that playback is already validated on every platform. A platform is playback-ready only after its native output backend, lifecycle handling, and device tests are implemented and verified.

## Architecture

- **Flutter / Dart** — application UI, navigation, library, playlists, queue, settings, and presentation state.
- **PAC / Rust** — audio decoding, PCM contracts and conversion, DSP primitives, resampling, and output-format planning.
- **Native output adapters** — platform-owned device lifecycle and scheduling:
  - Android: Kotlin / JNI / AudioTrack
  - iOS: Swift / Core Audio
  - Windows: WASAPI
  - macOS: Core Audio
  - Linux: PipeWire, with ALSA fallback where supported

The application owns queue and playback presentation state. PAC is an audio engine, not a second queue authority. PCM processing stays on native workers; audio buffers do not travel through Flutter method channels.

## Repository layout

- `apps/pocket_player` — Flutter application source.
- `engine/pac/rust` — PAC Rust engine, separated from PocketLink with provenance and notices retained.
- `docs` — architecture, platform support, and provenance records.

## Getting started

See [apps/pocket_player/README.md](apps/pocket_player/README.md) for Flutter setup and platform runner generation.

## Project status

This is the initial application and engine scaffold. Android is the first native playback integration target because the existing PAC production output path is Android-specific. Other platforms require separate output adapters; shared Rust decoding alone does not provide audio playback.

## License

Pocket Player and PAC-derived code are distributed under **GPL-3.0-only**, subject to third-party licenses listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). See [LICENSE](LICENSE).

## Design references

The interface uses original Pocket Player components and assets. Mochy Music and Retro Music Player are visual references only; their source code, assets, icons, and branding are not copied into this project.
