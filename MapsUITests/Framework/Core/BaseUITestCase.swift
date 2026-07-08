import XCTest

class BaseUITestCase: XCTestCase {
    var maps: MapsApp!
    var springboard: XCUIApplication!

    override func setUpWithError() throws {
        try super.setUpWithError()
        continueAfterFailure = false
        maps = MapsApp()
        springboard = XCUIApplication(bundleIdentifier: TestConfig.springboardBundleIdentifier)
        addSystemAlertHandlers()
    }

    override func tearDownWithError() throws {
        if let maps, testRun?.hasSucceeded == false {
            ScreenshotHelper.attachScreenshot(from: maps.app, name: "Failure - Apple Maps")
            ScreenshotHelper.attachDebugDescription(from: maps.app, name: "Failure - Apple Maps UI Tree")
        }
        maps?.terminate()
        try super.tearDownWithError()
    }

    func launchMaps() {
        maps.launch()
        PermissionHandler.handleKnownSystemPrompts(using: springboard)
    }

    func requireNetworkMapsTests(file: StaticString = #filePath, line: UInt = #line) throws {
        try XCTSkipUnless(
            TestConfig.runNetworkDependentTests,
            "Set RUN_MAPS_NETWORK_TESTS=true to run Apple Maps search/routing flows.",
            file: file,
            line: line
        )
    }

    private func addSystemAlertHandlers() {
        addUIInterruptionMonitor(withDescription: "Apple Maps system prompts") { alert in
            let preferredButtons = [
                "Allow While Using App",
                "Allow Once",
                "Continue",
                "OK",
                "Not Now",
                "Don’t Allow",
                "Don't Allow"
            ]

            for title in preferredButtons {
                let button = alert.buttons[title]
                if button.exists {
                    button.tap()
                    return true
                }
            }

            let firstButton = alert.buttons.firstMatch
            if firstButton.exists {
                firstButton.tap()
                return true
            }

            return false
        }
    }
}
