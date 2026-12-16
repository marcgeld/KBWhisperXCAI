import CKBWhisperXCAI

public enum SignalMath {
    public static func samples(forDuration seconds: Double, sampleRate: Int32) -> Int64 {
        kbwx_samples_for_duration(seconds, sampleRate)
    }
}
