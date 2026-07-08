import XCTest

final class AppleMapsSearchTests: BaseUITestCase {
    func testSearchKnownPlaceUsingStaticScenario() throws {
        try requireNetworkMapsTests()

        let scenarios = try StaticScenarioLoader.load()
        let scenario = try XCTUnwrap(
            scenarios.first { $0.id == "search-apple-park" },
            "Expected static Apple Park scenario to exist."
        )

        launchMaps()
        maps.search.search(for: scenario.query)
        maps.search.assertSearchResultsVisible()
        ScreenshotHelper.attachScreenshot(from: maps.app, name: "Search results - \(scenario.id)")
    }

    func testOpenFirstSearchResultDetails() throws {
        try requireNetworkMapsTests()

        let scenario = try XCTUnwrap(
            try StaticScenarioLoader.load().first { $0.type == .search && $0.priority == .regression },
            "Expected a regression search scenario to exist."
        )

        launchMaps()
        maps.search.search(for: scenario.query)
        maps.search.assertSearchResultsVisible()
        maps.search.openFirstResult()
        maps.placeDetails.assertDetailsVisible()
        ScreenshotHelper.attachScreenshot(from: maps.app, name: "Place details - \(scenario.id)")
    }
}
