import Foundation

struct OpenAIService {
    private static let keychainKey = "openai_api_key"

    static func saveAPIKey(_ key: String) {
        KeychainService.save(key, forKey: keychainKey)
    }

    static func loadAPIKey() -> String? {
        KeychainService.load(forKey: keychainKey)
    }

    static func chat(messages: [[String: String]], systemPrompt: String) async throws -> String {
        guard let apiKey = loadAPIKey(), !apiKey.isEmpty else {
            return sampleResponse(for: messages.last?["content"] ?? "")
        }

        let url = URL(string: "https://api.openai.com/v1/chat/completions")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        var allMessages: [[String: String]] = [["role": "system", "content": systemPrompt]]
        allMessages.append(contentsOf: messages)

        let body: [String: Any] = [
            "model": "gpt-4o-mini",
            "messages": allMessages,
            "max_tokens": 300,
            "temperature": 0.7
        ]
        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        let decoded = try JSONDecoder().decode(OpenAIResponse.self, from: data)
        return decoded.choices.first?.message.content ?? "I'm sorry, I couldn't understand that."
    }

    private static func sampleResponse(for input: String) -> String {
        let responses = [
            "¡Hola! Bienvenido al café. ¿Qué desea tomar?\n\n💡 Tip: Great start! Try using 'Me gustaría...' (I would like...) when ordering.",
            "Bonjour! Je suis votre tuteur. Comment puis-je vous aider?\n\n💡 Tip: Remember to use 'vous' for formal situations and 'tu' with friends.",
            "こんにちは！カフェへようこそ。何にしますか？\n\n💡 Tip: 'すみません' (Sumimasen) is used to get a waiter's attention politely.",
            "¡Muy bien! Su pronunciación es excelente. Sigamos practicando.\n\n💡 Tip: You used the subjunctive correctly! Keep it up.",
            "Excellent! You're making great progress. Let's continue our conversation.\n\n💡 Tip: Try to use more connecting phrases like 'además' (furthermore) or 'sin embargo' (however)."
        ]
        return responses[Int.random(in: 0..<responses.count)]
    }
}

private struct OpenAIResponse: Decodable {
    struct Choice: Decodable {
        struct Message: Decodable {
            let content: String
        }
        let message: Message
    }
    let choices: [Choice]
}
