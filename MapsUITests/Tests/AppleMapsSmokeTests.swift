import XCTest

final class AppleMapsSmokeTests: BaseUITestCase {
    func testAppleMapsLaunchesAndSearchEntryPointIsVisible() {
        launchMaps()
        maps.search.assertSearchEntryPointVisible()
        ScreenshotHelper.attachScreenshot(from: maps.app, name: "Apple Maps launch smoke")
    }
}
