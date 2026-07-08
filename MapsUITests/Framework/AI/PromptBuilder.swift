import Foundation

enum PromptBuilder {
    static func mapsScenarioPrompt(locale: String, count: Int) -> String {
        """
        Generate \(count) Apple Maps UI test scenarios for an iOS simulator.

        Requirements:
        - Locale: \(locale)
        - Keep destinations globally recognizable and safe for automation.
        - Prefer stable public landmarks, airports, parks, museums, or corporate campuses.
        - Do not include home addresses or private personal locations.
        - Include a mix of search and route scenarios.
        - Return only JSON matching this schema:
          {
            "scenarios": [
              {
                "id": "string-kebab-case",
                "type": "search" | "route",
                "query": "string used in Maps search field",
                "origin": "nullable string",
                "destination": "nullable string",
                "expectedResultHint": "short text hint",
                "priority": "smoke" | "regression" | "edge"
              }
            ]
          }
        """
    }
}
