import XCTest

enum PermissionHandler {
    static func handleKnownSystemPrompts(using springboard: XCUIApplication) {
        let candidates = [
            springboard.alerts.buttons["Allow While Using App"],
            springboard.alerts.buttons["Allow Once"],
            springboard.alerts.buttons["Continue"],
            springboard.alerts.buttons["OK"],
            springboard.alerts.buttons["Not Now"]
        ]

        for candidate in candidates where candidate.waitForExistence(timeout: 1) {
            candidate.tap()
            return
        }
    }
}
