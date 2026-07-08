import XCTest

extension XCUIElement {
    func clearAndTypeText(_ text: String) {
        tap()

        if let currentValue = value as? String, currentValue.isEmpty == false {
            let deleteSequence = String(repeating: XCUIKeyboardKey.delete.rawValue, count: currentValue.count)
            typeText(deleteSequence)
        }

        typeText(text)
    }

    func tapIfExists(timeout: TimeInterval = TestConfig.shortTimeout) -> Bool {
        guard waitForExistence(timeout: timeout) else { return false }
        tap()
        return true
    }
}

extension XCUIApplication {
    func firstExistingElement(_ candidates: [XCUIElement]) -> XCUIElement? {
        candidates.first(where: { $0.exists })
    }
}
