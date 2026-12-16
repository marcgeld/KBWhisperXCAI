import Foundation

public protocol WhisperTranscriber: Sendable {
    func transcribe(audioURL: URL) async throws -> [TranscriptionSegment]
}

public protocol Wav2Vec2Aligner: Sendable {
    func align(segments: [TranscriptionSegment], audioURL: URL) async throws -> [AlignedSegment]
}

public protocol SpeakerDiarizer: Sendable {
    func diarize(audioURL: URL) async throws -> [SpeakerTurn]
}
