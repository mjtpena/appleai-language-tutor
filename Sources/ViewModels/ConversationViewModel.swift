import CoreData
import Foundation
import SwiftUI

struct ChatMessage: Identifiable, Sendable {
    let id: UUID
    let role: String
    let content: String
    let timestamp: Date
}

@MainActor
@Observable
final class ConversationViewModel {
    var messages: [ChatMessage] = []
    var isLoading: Bool = false
    var errorMessage: String?

    private let language: Language
    private let scenario: Scenario
    private let context: NSManagedObjectContext
    private let startTime: Date = Date()

    /// Maximum number of messages sent to the API to avoid token overflow.
    private static let maxAPIMessages = 20

    init(language: Language, scenario: Scenario,
         context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.language = language
        self.scenario = scenario
        self.context = context
    }

    var systemPrompt: String {
        // Use a shorter prompt when conversation is long to avoid token overflow.
        if messages.count > 15 {
            return "You are a \(language.name) tutor. Scenario: \(scenario.name). Reply naturally in \(language.name) with a '💡 Tip:' line in English."
        }
        return """
        You are a \(language.name) tutor helping a beginner student practice conversational \(language.name).
        Current scenario: \(scenario.name)
        Rules:
        1. Respond naturally in \(language.name) (use simple language for beginners)
        2. After your response, add a "💡 Tip:" line in English noting any grammar/vocab improvements
        3. Keep responses to 2-3 sentences
        4. If the student makes a mistake, gently correct it in your tip
        5. Encourage the student warmly
        Start by greeting them and setting up the scenario.
        """
    }

    func startConversation() async {
        guard messages.isEmpty else { return }
        isLoading = true
        do {
            let response = try await OpenAIService.chat(messages: [], systemPrompt: systemPrompt)
            let msg = ChatMessage(id: UUID(), role: "assistant", content: response, timestamp: Date())
            messages.append(msg)
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    func sendMessage(_ text: String) async {
        guard !text.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        let userMsg = ChatMessage(id: UUID(), role: "user", content: text, timestamp: Date())
        messages.append(userMsg)
        isLoading = true
        errorMessage = nil

        // Bound API payload to last maxAPIMessages to prevent token overflow.
        let recentMessages = Array(messages.suffix(Self.maxAPIMessages))
        let apiMessages = recentMessages.map { ["role": $0.role, "content": $0.content] }
        do {
            let response = try await OpenAIService.chat(messages: apiMessages, systemPrompt: systemPrompt)
            let assistantMsg = ChatMessage(id: UUID(), role: "assistant", content: response, timestamp: Date())
            messages.append(assistantMsg)
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    func saveSession(xpEarned: Int16) {
        let xp = max(0, xpEarned)
        let session = ConversationSession(context: context)
        session.id = UUID()
        session.language = language.id
        session.scenario = scenario.id
        session.date = Date()
        session.xpEarned = xp
        session.durationSeconds = Int32(Date().timeIntervalSince(startTime))
        let encoded = messages.map { ["role": $0.role, "content": $0.content] }
        if let data = try? JSONSerialization.data(withJSONObject: encoded),
           let jsonString = String(data: data, encoding: .utf8) {
            session.messages = jsonString
        } else {
            session.messages = "[]"
        }
        do {
            try context.save()
        } catch {
            print("Core Data saveSession error: \(error)")
        }
    }
}
