import XCTest

/// Builds a fresh XCUIApplication with test hooks. The app must read these
/// arguments and environment keys (e.g. in AppDelegate / @main App init) for them to take effect.
struct LaunchConfig {
    var arguments: [String] = ["-uiTesting"]
    var environment: [String: String] = [:]

    /// Resets persisted state (keychain, user defaults, caches) on launch.
    func resettingState() -> LaunchConfig {
        var copy = self
        copy.arguments.append("-resetState")
        return copy
    }

    func with(argument: String) -> LaunchConfig {
        var copy = self
        copy.arguments.append(argument)
        return copy
    }

    func with(env key: String, _ value: String) -> LaunchConfig {
        var copy = self
        copy.environment[key] = value
        return copy
    }

    @discardableResult
    func launch() -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments += arguments
        app.launchEnvironment.merge(environment) { _, new in new }
        app.launch()
        return app
    }
}
