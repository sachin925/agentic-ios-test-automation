import XCTest

extension XCUIElement {
    /// Waits until the element exists and is hittable (on screen and not covered).
    @discardableResult
    func waitUntilHittable(timeout: TimeInterval = 10) -> Bool {
        let predicate = NSPredicate(format: "exists == true AND hittable == true")
        let expectation = XCTNSPredicateExpectation(predicate: predicate, object: self)
        return XCTWaiter().wait(for: [expectation], timeout: timeout) == .completed
    }

    /// Waits until the element no longer exists (e.g. a spinner or toast).
    @discardableResult
    func waitUntilGone(timeout: TimeInterval = 10) -> Bool {
        let predicate = NSPredicate(format: "exists == false")
        let expectation = XCTNSPredicateExpectation(predicate: predicate, object: self)
        return XCTWaiter().wait(for: [expectation], timeout: timeout) == .completed
    }

    /// Taps once the element is hittable; fails the test otherwise.
    func tapWhenReady(timeout: TimeInterval = 10,
                      file: StaticString = #filePath,
                      line: UInt = #line) {
        XCTAssertTrue(waitUntilHittable(timeout: timeout),
                      "Element not hittable within \(timeout)s: \(self)",
                      file: file, line: line)
        tap()
    }

    /// Clears any existing text, then types the new value.
    func clearAndType(_ text: String, timeout: TimeInterval = 10) {
        tapWhenReady(timeout: timeout)
        if let current = value as? String, !current.isEmpty, current != placeholderValue {
            typeText(String(repeating: XCUIKeyboardKey.delete.rawValue, count: current.count))
        }
        typeText(text)
    }
}
