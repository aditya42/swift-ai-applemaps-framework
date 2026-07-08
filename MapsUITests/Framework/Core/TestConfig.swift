import Foundation

enum TestConfig {
    static let mapsBundleIdentifier = env("MAPS_BUNDLE_ID", defaultValue: "com.apple.Maps")
    static let springboardBundleIdentifier = "com.apple.springboard"
    static let locale = env("TEST_LOCALE", defaultValue: "en_US")

    static let defaultTimeout: TimeInterval = doubleEnv("DEFAULT_TIMEOUT", defaultValue: 12)
    static let shortTimeout: TimeInterval = doubleEnv("SHORT_TIMEOUT", defaultValue: 4)
    static let longTimeout: TimeInterval = doubleEnv("LONG_TIMEOUT", defaultValue: 30)

    static let runNetworkDependentTests = boolEnv("RUN_MAPS_NETWORK_TESTS")
    static let runAIScenarioTests = boolEnv("AI_SCENARIO_TESTS")

    static let openAIAPIKey = env("OPENAI_API_KEY", defaultValue: "")
    static let openAIModel = env("OPENAI_MODEL", defaultValue: "gpt-5.5")

    private static func env(_ key: String, defaultValue: String) -> String {
        let value = ProcessInfo.processInfo.environment[key]
        guard let value, value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false else {
            return defaultValue
        }
        return value
    }

    private static func boolEnv(_ key: String) -> Bool {
        let normalized = env(key, defaultValue: "false").lowercased()
        return ["1", "true", "yes", "y"].contains(normalized)
    }

    private static func doubleEnv(_ key: String, defaultValue: TimeInterval) -> TimeInterval {
        guard let value = Double(env(key, defaultValue: "")) else { return defaultValue }
        return value
    }
}
