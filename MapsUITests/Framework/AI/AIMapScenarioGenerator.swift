import Foundation

final class AIMapScenarioGenerator {
    private let clientFactory: () throws -> OpenAIScenarioClient

    init(clientFactory: @escaping () throws -> OpenAIScenarioClient = { try OpenAIScenarioClient() }) {
        self.clientFactory = clientFactory
    }

    func generate(count: Int = 3, locale: String = TestConfig.locale) throws -> [MapScenario] {
        let prompt = PromptBuilder.mapsScenarioPrompt(locale: locale, count: count)
        let client = try clientFactory()
        return try client.generateScenarios(prompt: prompt)
    }
}
