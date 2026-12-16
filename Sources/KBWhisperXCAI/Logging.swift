#if canImport(OSLog)
import OSLog

public typealias KBWhisperXLogger = Logger
#else

public struct KBWhisperXLogger: Sendable {
    public init(subsystem: String, category: String) {}

    public func info(_ message: String) {}
}
#endif
