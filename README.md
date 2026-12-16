# KBWhisperXCAI

`KBWhisperXCAI` is a native Swift package scaffold for running a WhisperX-style pipeline with KBLab Swedish Whisper (ASR) and Wav2Vec2 (alignment) models on Apple platforms.

## Goals

- Native implementation only (Swift, C, C++)
- No Python runtime dependency in shipped apps
- Python allowed only for offline model conversion workflows
- Concurrency-first API using Swift Concurrency (`actor` pipeline)
- Logging via `OSLog`
- Tests with Swift Testing

## Supported platforms

- iOS 27+
- iPadOS 27+ (covered by the iOS deployment target in SwiftPM)
- macOS 27+

## Package layout

- `Sources/KBWhisperXCAI`
  - `KBWhisperXPipeline`: actor-based orchestrator for transcription, alignment, and optional diarization
  - model/protocol types for ASR, alignment, and speaker stages
  - `CoreAIEnvironment`: runtime availability surface for Apple Core AI
  - `SignalMath`: Swift API backed by C/C++ implementation
- `Sources/CKBWhisperXCAI`
  - native C header and C++ implementation used from Swift
- `Tests/KBWhisperXCAITests`
  - Swift Testing coverage for pipeline orchestration and C/C++ bridge

## Build and test

```bash
swift build --build-tests
swift test
```

## Apple API references

- Swift Concurrency: <https://developer.apple.com/documentation/swift/concurrency>
- OSLog: <https://developer.apple.com/documentation/os/logging>
- Swift Testing: <https://developer.apple.com/documentation/testing>
- Swift Package Manager: <https://www.swift.org/documentation/package-manager/>
- Core AI: <https://developer.apple.com/documentation/coreai>

## License

Apache-2.0 (see `LICENSE`).
