import Foundation
import XCTest

enum StaticScenarioLoader {
    static func load(fileName: String = "map_scenarios", bundle: Bundle = Bundle(for: BundleToken.self)) throws -> [MapScenario] {
        guard let url = bundle.url(forResource: fileName, withExtension: "json") else {
            throw XCTSkip("Scenario file \(fileName).json was not found in the UI test bundle.")
        }

        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(MapScenarioFile.self, from: data).scenarios
    }
}

private final class BundleToken {}
