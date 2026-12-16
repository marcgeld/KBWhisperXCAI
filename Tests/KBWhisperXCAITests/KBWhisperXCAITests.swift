import Foundation
import Testing
@testable import KBWhisperXCAI

private struct MockTranscriber: WhisperTranscriber {
    let segments: [TranscriptionSegment]

    func transcribe(audioURL: URL) async throws -> [TranscriptionSegment] {
        segments
    }
}

private struct MockAligner: Wav2Vec2Aligner {
    func align(segments: [TranscriptionSegment], audioURL: URL) async throws -> [AlignedSegment] {
        segments.map { AlignedSegment(transcription: $0, speakerID: nil) }
    }
}

private struct MockDiarizer: SpeakerDiarizer {
    let turns: [SpeakerTurn]

    func diarize(audioURL: URL) async throws -> [SpeakerTurn] {
        turns
    }
}

@Test func computesSamplesUsingNativeLayer() {
    #expect(SignalMath.samples(forDuration: 1.5, sampleRate: 16_000) == 24_000)
    #expect(SignalMath.samples(forDuration: -1.0, sampleRate: 16_000) == 0)
}

@Test func runsPipelineWithDiarization() async throws {
    let segment = TranscriptionSegment(text: "hej världen", startSeconds: 0.0, endSeconds: 1.2)
    let pipeline = KBWhisperXPipeline(
        transcriber: MockTranscriber(segments: [segment]),
        aligner: MockAligner(),
        diarizer: MockDiarizer(turns: [SpeakerTurn(speakerID: "speaker-1", startSeconds: 0.0, endSeconds: 2.0)])
    )

    let result = try await pipeline.run(audioURL: URL(fileURLWithPath: "/tmp/audio.wav"))

    #expect(result.alignedSegments.count == 1)
    #expect(result.alignedSegments[0].speakerID == "speaker-1")
    #expect(result.alignedSegments[0].transcription.text == "hej världen")
}

@Test func rejectsNonFileURLs() async {
    let pipeline = KBWhisperXPipeline(
        transcriber: MockTranscriber(segments: []),
        aligner: MockAligner()
    )

    await #expect(throws: KBWhisperXCAIError.invalidAudioURL) {
        _ = try await pipeline.run(audioURL: URL(string: "https://example.com/audio.wav")!)
    }
}
