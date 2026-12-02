import XCTest

/// Base for all screen objects. Screen objects own queries and actions; tests own assertions.
protocol BaseScreen {
    var app: XCUIApplication { get }
    /// The most stable element that proves this screen is showing.
    var rootElement: XCUIElement { get }
}

extension BaseScreen {
    /// Waits for the screen to appear. Fails the current test with a clear message if it doesn't.
    @discardableResult
    func waitUntilVisible(timeout: TimeInterval = 10,
                          file: StaticString = #filePath,
                          line: UInt = #line) -> Self {
        XCTAssertTrue(rootElement.waitForExistence(timeout: timeout),
                      "\(Self.self) did not appear within \(timeout)s",
                      file: file, line: line)
        return self
    }

    var isVisible: Bool { rootElement.exists }
}
