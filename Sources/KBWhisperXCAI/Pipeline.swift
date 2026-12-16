import Foundation

public actor KBWhisperXPipeline {
    private let transcriber: any WhisperTranscriber
    private let aligner: any Wav2Vec2Aligner
    private let diarizer: (any SpeakerDiarizer)?
    private let logger = KBWhisperXLogger(subsystem: "com.kblab.KBWhisperXCAI", category: "pipeline")

    public init(
        transcriber: any WhisperTranscriber,
        aligner: any Wav2Vec2Aligner,
        diarizer: (any SpeakerDiarizer)? = nil
    ) {
        self.transcriber = transcriber
        self.aligner = aligner
        self.diarizer = diarizer
    }

    public func run(audioURL: URL) async throws -> WhisperXResult {
        guard audioURL.isFileURL else {
            throw KBWhisperXCAIError.invalidAudioURL
        }

        logger.info("Starting transcription for \(audioURL.path(percentEncoded: false))")

        let transcription = try await transcriber.transcribe(audioURL: audioURL)
        var aligned = try await aligner.align(segments: transcription, audioURL: audioURL)

        if let diarizer {
            let speakerTurns = try await diarizer.diarize(audioURL: audioURL)
            aligned = merge(alignedSegments: aligned, speakerTurns: speakerTurns)
        }

        logger.info("Pipeline produced \(aligned.count) aligned segments")
        return WhisperXResult(alignedSegments: aligned)
    }

    private func merge(alignedSegments: [AlignedSegment], speakerTurns: [SpeakerTurn]) -> [AlignedSegment] {
        alignedSegments.map { segment in
            guard let speaker = speakerTurns.first(where: { turn in
                turn.startSeconds <= segment.transcription.startSeconds
                    && turn.endSeconds >= segment.transcription.endSeconds
            }) else {
                return segment
            }

            return AlignedSegment(transcription: segment.transcription, speakerID: speaker.speakerID)
        }
    }
}
