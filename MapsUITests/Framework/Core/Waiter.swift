import XCTest

enum Waiter {
    @discardableResult
    static func waitForExistence(
        _ element: XCUIElement,
        timeout: TimeInterval = TestConfig.defaultTimeout,
        message: String = "Expected element to exist",
        file: StaticString = #filePath,
        line: UInt = #line
    ) -> XCUIElement {
        XCTAssertTrue(element.waitForExistence(timeout: timeout), message, file: file, line: line)
        return element
    }

    @discardableResult
    static func waitForAny(
        _ elements: [XCUIElement],
        timeout: TimeInterval = TestConfig.defaultTimeout,
        message: String = "Expected one of the candidate elements to exist",
        file: StaticString = #filePath,
        line: UInt = #line
    ) -> XCUIElement {
        let deadline = Date().addingTimeInterval(timeout)
        while Date() < deadline {
            if let found = elements.first(where: { $0.exists }) {
                return found
            }
            RunLoop.current.run(until: Date().addingTimeInterval(0.25))
        }

        XCTFail(message, file: file, line: line)
        return elements.first ?? XCUIApplication().otherElements.firstMatch
    }

    static func waitUntil(
        timeout: TimeInterval = TestConfig.defaultTimeout,
        pollInterval: TimeInterval = 0.25,
        _ condition: @escaping () -> Bool
    ) -> Bool {
        let deadline = Date().addingTimeInterval(timeout)
        while Date() < deadline {
            if condition() { return true }
            RunLoop.current.run(until: Date().addingTimeInterval(pollInterval))
        }
        return false
    }
}
