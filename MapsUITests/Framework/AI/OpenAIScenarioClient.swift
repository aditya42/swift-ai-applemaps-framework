import Foundation

enum OpenAIScenarioClientError: Error, CustomStringConvertible {
    case missingAPIKey
    case invalidURL
    case emptyResponse
    case invalidJSONPayload
    case responseParsingFailed

    var description: String {
        switch self {
        case .missingAPIKey:
            return "OPENAI_API_KEY is not configured."
        case .invalidURL:
            return "The OpenAI Responses API URL is invalid."
        case .emptyResponse:
            return "The OpenAI Responses API returned an empty response."
        case .invalidJSONPayload:
            return "Unable to build a valid JSON request payload."
        case .responseParsingFailed:
            return "Unable to parse generated scenarios from the AI response."
        }
    }
}

final class OpenAIScenarioClient {
    private let apiKey: String
    private let model: String
    private let endpoint: URL
    private let urlSession: URLSession

    init(
        apiKey: String = TestConfig.openAIAPIKey,
        model: String = TestConfig.openAIModel,
        endpoint: URL? = URL(string: "https://api.openai.com/v1/responses"),
        urlSession: URLSession = .shared
    ) throws {
        guard apiKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false else {
            throw OpenAIScenarioClientError.missingAPIKey
        }
        guard let endpoint else { throw OpenAIScenarioClientError.invalidURL }

        self.apiKey = apiKey
        self.model = model
        self.endpoint = endpoint
        self.urlSession = urlSession
    }

    func generateScenarios(prompt: String, timeout: TimeInterval = 45) throws -> [MapScenario] {
        var request = URLRequest(url: endpoint)
        request.httpMethod = "POST"
        request.timeoutInterval = timeout
        request.addValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try requestBody(prompt: prompt)

        let semaphore = DispatchSemaphore(value: 0)
        var resultData: Data?
        var resultError: Error?

        let task = urlSession.dataTask(with: request) { data, _, error in
            resultData = data
            resultError = error
            semaphore.signal()
        }
        task.resume()

        _ = semaphore.wait(timeout: .now() + timeout)

        if let resultError { throw resultError }
        guard let resultData, resultData.isEmpty == false else {
            throw OpenAIScenarioClientError.emptyResponse
        }

        return try parseScenarios(from: resultData)
    }

    private func requestBody(prompt: String) throws -> Data {
        let schema: [String: Any] = [
            "type": "object",
            "additionalProperties": false,
            "properties": [
                "scenarios": [
                    "type": "array",
                    "items": [
                        "type": "object",
                        "additionalProperties": false,
                        "properties": [
                            "id": ["type": "string"],
                            "type": ["type": "string", "enum": ["search", "route"]],
                            "query": ["type": "string"],
                            "origin": ["type": ["string", "null"]],
                            "destination": ["type": ["string", "null"]],
                            "expectedResultHint": ["type": "string"],
                            "priority": ["type": "string", "enum": ["smoke", "regression", "edge"]]
                        ],
                        "required": ["id", "type", "query", "origin", "destination", "expectedResultHint", "priority"]
                    ]
                ]
            ],
            "required": ["scenarios"]
        ]

        let body: [String: Any] = [
            "model": model,
            "input": prompt,
            "text": [
                "format": [
                    "type": "json_schema",
                    "name": "map_scenarios",
                    "strict": true,
                    "schema": schema
                ]
            ]
        ]

        guard JSONSerialization.isValidJSONObject(body) else {
            throw OpenAIScenarioClientError.invalidJSONPayload
        }
        return try JSONSerialization.data(withJSONObject: body, options: [])
    }

    private func parseScenarios(from data: Data) throws -> [MapScenario] {
        if let direct = try? JSONDecoder().decode(MapScenarioFile.self, from: data) {
            return direct.scenarios
        }

        let jsonObject = try JSONSerialization.jsonObject(with: data, options: [])
        let textCandidates = collectTextValues(from: jsonObject)

        for text in textCandidates {
            if let payloadData = text.data(using: .utf8),
               let file = try? JSONDecoder().decode(MapScenarioFile.self, from: payloadData) {
                return file.scenarios
            }
        }

        if let extracted = extractJSONObjectString(from: String(data: data, encoding: .utf8) ?? ""),
           let payloadData = extracted.data(using: .utf8),
           let file = try? JSONDecoder().decode(MapScenarioFile.self, from: payloadData) {
            return file.scenarios
        }

        throw OpenAIScenarioClientError.responseParsingFailed
    }

    private func collectTextValues(from object: Any) -> [String] {
        if let string = object as? String {
            return [string]
        }

        if let array = object as? [Any] {
            return array.flatMap { collectTextValues(from: $0) }
        }

        if let dictionary = object as? [String: Any] {
            return dictionary.values.flatMap { collectTextValues(from: $0) }
        }

        return []
    }

    private func extractJSONObjectString(from text: String) -> String? {
        guard let start = text.firstIndex(of: "{"), let end = text.lastIndex(of: "}") else {
            return nil
        }
        return String(text[start...end])
    }
}
