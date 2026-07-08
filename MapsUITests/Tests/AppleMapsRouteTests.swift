import XCTest

final class AppleMapsRouteTests: BaseUITestCase {
    func testRoutePreviewForKnownDestination() throws {
        try requireNetworkMapsTests()

        let scenario = try XCTUnwrap(
            try StaticScenarioLoader.load().first { $0.type == .route },
            "Expected a route scenario to exist."
        )

        launchMaps()
        maps.search.search(for: scenario.query)
        maps.search.assertSearchResultsVisible()
        maps.search.openFirstResult()
        maps.placeDetails.assertDetailsVisible()

        let didTapDirections = maps.placeDetails.tapDirectionsIfAvailable()
        XCTAssertTrue(didTapDirections, "Expected Directions/Route button to be available on the place details screen.")

        maps.routes.assertRoutePreviewVisible()
        ScreenshotHelper.attachScreenshot(from: maps.app, name: "Route preview - \(scenario.id)")
    }
}
