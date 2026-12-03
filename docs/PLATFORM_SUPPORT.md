# Platform support matrix

All five platforms are first-build targets. This matrix distinguishes the intended target from verified playback support.

| Platform | UI target | PAC integration status | Native output target | Playback status |
|---|---|---|---|---|
| Android | Yes | Existing PAC JNI path is the starting point | Kotlin / AudioTrack | Port and validate in Pocket Player |
| iOS | Yes | Rust core requires a Swift/FFI bridge | Swift / Core Audio | Not implemented |
| Windows | Yes | Rust core requires a stable FFI boundary | WASAPI | Not implemented |
| macOS | Yes | Rust core requires a stable FFI boundary | Core Audio | Not implemented |
| Linux | Yes | Rust core requires a stable FFI boundary | PipeWire; ALSA fallback | Not implemented |

## Validation required per platform

- Build and package with the platform's supported toolchain.
- Enumerate and open the default output device.
- Verify play, pause, resume, seek, stop, and repeated track transitions.
- Verify device removal, route changes, and recovery after output errors.
- Verify supported sample rates, channel layouts, and sample formats.
- Measure underruns and confirm bounded memory behavior during long playback.
- Test physical devices; compilation is not evidence of correct audio output.

The upstream PAC blueprint describes a partially integrated Android path, not a complete cross-platform playback engine. The SPSC worker remains a tested primitive rather than the production scheduler; Adaptive/Custom negotiation is not fully connected to production output; Symphonia decoding is mono/stereo; DoP is gated to a specific Android USB mixer profile; native DSD/direct USB UAC and physical DAC validation are not complete. See [PAC blueprint](https://github.com/augztn/PocketLink/blob/testing-ground/docs/PAC_ENGINE_BLUEPRINT.md).
