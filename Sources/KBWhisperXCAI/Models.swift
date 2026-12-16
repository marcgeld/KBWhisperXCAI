import Foundation

public struct TranscriptionSegment: Sendable, Equatable {
    public let text: String
    public let startSeconds: Double
    public let endSeconds: Double

    public init(text: String, startSeconds: Double, endSeconds: Double) {
        self.text = text
        self.startSeconds = startSeconds
        self.endSeconds = endSeconds
    }
}

public struct SpeakerTurn: Sendable, Equatable {
    public let speakerID: String
    public let startSeconds: Double
    public let endSeconds: Double

    public init(speakerID: String, startSeconds: Double, endSeconds: Double) {
        self.speakerID = speakerID
        self.startSeconds = startSeconds
        self.endSeconds = endSeconds
    }
}

public struct AlignedSegment: Sendable, Equatable {
    public let transcription: TranscriptionSegment
    public let speakerID: String?

    public init(transcription: TranscriptionSegment, speakerID: String?) {
        self.transcription = transcription
        self.speakerID = speakerID
    }
}

public struct WhisperXResult: Sendable, Equatable {
    public let alignedSegments: [AlignedSegment]

    public init(alignedSegments: [AlignedSegment]) {
        self.alignedSegments = alignedSegments
    }
}
