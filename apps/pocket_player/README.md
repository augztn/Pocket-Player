# Pocket Player Flutter app

Install Flutter stable and enable the Android, iOS, Windows, macOS, and Linux toolchains.

Generate native runner folders from this directory:

```sh
flutter create --project-name pocket_player --org dev.augztn --platforms=android,ios,windows,macos,linux .
flutter pub get
flutter run -d <device-id>
```

Flutter generates only runners supported by the host OS and installed toolchains. iOS and macOS runners require macOS.

Checks:

```sh
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

The current screen is an original UI scaffold with sample library entries. It does not scan local media or play audio yet.
