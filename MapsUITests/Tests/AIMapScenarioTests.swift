import XCTest

final class AIMapScenarioTests: BaseUITestCase {
    func testAIGeneratesValidMapScenarios() throws {
        try XCTSkipUnless(TestConfig.runAIScenarioTests, "Set AI_SCENARIO_TESTS=true to run live AI scenario generation.")
        try XCTSkipUnless(TestConfig.openAIAPIKey.isEmpty == false, "Set OPENAI_API_KEY to run live AI scenario generation.")

        let scenarios = try AIMapScenarioGenerator().generate(count: 3)

        XCTAssertFalse(scenarios.isEmpty, "AI should generate at least one scenario.")
        XCTAssertTrue(scenarios.allSatisfy { $0.id.isEmpty == false })
        XCTAssertTrue(scenarios.allSatisfy { $0.query.isEmpty == false })
    }

    func testExecuteFirstAISearchScenario() throws {
        try requireNetworkMapsTests()
        try XCTSkipUnless(TestConfig.runAIScenarioTests, "Set AI_SCENARIO_TESTS=true to run AI-generated UI scenarios.")
        try XCTSkipUnless(TestConfig.openAIAPIKey.isEmpty == false, "Set OPENAI_API_KEY to run AI-generated UI scenarios.")

        let scenario = try XCTUnwrap(
            try AIMapScenarioGenerator().generate(count: 3).first { $0.type == .search },
            "Expected AI to generate at least one search scenario."
        )

        launchMaps()
        maps.search.search(for: scenario.query)
        maps.search.assertSearchResultsVisible()
        ScreenshotHelper.attachScreenshot(from: maps.app, name: "AI search scenario - \(scenario.id)")
    }
}
