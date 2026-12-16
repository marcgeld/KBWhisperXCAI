import Foundation

public enum KBWhisperXCAIError: Error, Equatable {
    case unavailableCoreAI
    case invalidAudioURL
}
