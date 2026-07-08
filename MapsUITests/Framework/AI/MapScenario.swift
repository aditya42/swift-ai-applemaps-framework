import Foundation

struct MapScenarioFile: Codable {
    let scenarios: [MapScenario]
}

struct MapScenario: Codable, Equatable {
    let id: String
    let type: ScenarioType
    let query: String
    let origin: String?
    let destination: String?
    let expectedResultHint: String
    let priority: Priority

    enum ScenarioType: String, Codable {
        case search
        case route
    }

    enum Priority: String, Codable {
        case smoke
        case regression
        case edge
    }
}
