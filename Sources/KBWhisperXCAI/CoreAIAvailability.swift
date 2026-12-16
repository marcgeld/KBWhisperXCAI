#if canImport(CoreAI)
import CoreAI
#endif

public enum CoreAIAvailability: Sendable {
    case available
    case unavailable
}

public enum CoreAIEnvironment {
    public static var availability: CoreAIAvailability {
        #if canImport(CoreAI)
        .available
        #else
        .unavailable
        #endif
    }
}
