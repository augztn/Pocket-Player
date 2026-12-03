# PAC Rust core

Crate: `pocketlink_audio_core` (kept unchanged for source traceability).

This crate is separated from PocketLink's PAC package. Its source commit and original licensing are recorded in the repository provenance documentation. Do not rename the crate or remove upstream attribution without a deliberate compatibility and licensing review.

## Build and test

```sh
cargo test --manifest-path engine/pac/rust/Cargo.toml
cargo clippy --manifest-path engine/pac/rust/Cargo.toml --all-targets -- -D warnings
```

The crate includes Android JNI entry points and portable Rust audio modules. A successful desktop build does not establish playback support on any platform.
