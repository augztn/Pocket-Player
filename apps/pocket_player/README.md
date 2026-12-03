# Pocket Player Flutter app

Install Flutter stable and enable the Android, iOS, Windows, macOS, and Linux toolchains.

The Dart application source is kept here. To generate platform runner projects without overwriting the app's authored Dart files, create a temporary Flutter project and copy only its runner folders:

```sh
tmp_dir="$(mktemp -d)"
flutter create --project-name pocket_player --org dev.augztn --platforms=android,ios,windows,macos,linux "$tmp_dir/pocket_player"
for platform in android ios windows macos linux; do
  cp -R "$tmp_dir/pocket_player/$platform" .
done
cp "$tmp_dir/pocket_player/.metadata" .
rm -rf "$tmp_dir"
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
