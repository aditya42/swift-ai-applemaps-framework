import XCTest

final class RouteScreen {
    private let app: XCUIApplication

    init(app: XCUIApplication) {
        self.app = app
    }

    private var routePreviewCandidates: [XCUIElement] {
        [
            app.buttons["Go"],
            app.buttons["Start"],
            app.buttons["Drive"],
            app.buttons["Walk"],
            app.buttons["Transit"],
            app.staticTexts["Routes"],
            app.staticTexts["Directions"]
        ]
    }

    func assertRoutePreviewVisible(file: StaticString = #filePath, line: UInt = #line) {
        _ = Waiter.waitForAny(
            routePreviewCandidates,
            timeout: TestConfig.longTimeout,
            message: "Expected Apple Maps route preview to be visible.",
            file: file,
            line: line
        )
    }
}
