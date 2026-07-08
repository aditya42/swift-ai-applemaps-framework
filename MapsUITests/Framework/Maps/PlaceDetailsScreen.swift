import XCTest

final class PlaceDetailsScreen {
    private let app: XCUIApplication

    init(app: XCUIApplication) {
        self.app = app
    }

    private var detailsCandidates: [XCUIElement] {
        [
            app.buttons["Directions"],
            app.buttons["Route"],
            app.buttons["Routes"],
            app.buttons["Call"],
            app.buttons["Website"],
            app.staticTexts["Directions"],
            app.scrollViews.firstMatch
        ]
    }

    func assertDetailsVisible(file: StaticString = #filePath, line: UInt = #line) {
        _ = Waiter.waitForAny(
            detailsCandidates,
            timeout: TestConfig.longTimeout,
            message: "Expected Apple Maps place details to be visible.",
            file: file,
            line: line
        )
    }

    @discardableResult
    func tapDirectionsIfAvailable() -> Bool {
        let candidates = [
            app.buttons["Directions"],
            app.buttons["Route"],
            app.buttons["Routes"]
        ]

        for candidate in candidates where candidate.exists {
            candidate.tap()
            return true
        }
        return false
    }
}
