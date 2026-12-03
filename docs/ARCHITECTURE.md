# Pocket Player architecture

## Ownership boundaries

Flutter owns product state: library presentation, playlists, queue order, repeat/shuffle policy, current-item selection, navigation, and user preferences.

PAC owns audio work: source probing, decoding, PCM format validation, processing, resampling, and native output contracts. PAC does not own a second queue or presentation state.

Platform adapters own hardware output and operating-system integration. They translate PAC output contracts to the native audio API and report capabilities and lifecycle events.

## Data flow

1. Flutter resolves the selected media item and queue position.
2. The playback coordinator sends a versioned command and source handle to PAC.
3. PAC opens the source, probes the stream, decodes and processes audio on native workers.
4. The platform output adapter negotiates a supported format and schedules PCM to the device.
5. PAC reports playback state, position, format and errors as metadata events.
6. Flutter updates presentation state. PCM buffers never pass through Dart method channels.

## Threading constraints

- No file or network I/O on an audio output callback.
- Use bounded queues and preallocated buffers between decode/process and output stages.
- No unbounded allocation, blocking lock, or logging work in a real-time callback.
- Session epochs invalidate stale asynchronous work after track changes or stop.
- Cancellation must be explicit; synchronous source reads may not be interruptible mid-read.
- Queue overflow and underrun policies must be explicit and observable.

## Platform strategy

- Android: adapt the existing Kotlin/JNI AudioTrack path first.
- iOS: implement a Swift/Core Audio output adapter.
- Windows: implement a WASAPI output adapter.
- macOS: implement a Core Audio output adapter.
- Linux: implement PipeWire output, with ALSA fallback where support and testing justify it.

The first repository state includes an application scaffold and the separated PAC source. Native playback adapters beyond the existing Android implementation are future work.
