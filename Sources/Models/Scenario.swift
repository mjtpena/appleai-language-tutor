import Foundation

struct Scenario: Identifiable, Hashable {
    let id: String
    let name: String
    let emoji: String
    let description: String

    static let all: [Scenario] = [
        Scenario(id: "cafe", name: "At the Café", emoji: "☕", description: "Order drinks and chat at a local café"),
        Scenario(id: "airport", name: "At the Airport", emoji: "✈️", description: "Navigate check-in and customs"),
        Scenario(id: "hotel", name: "Hotel Check-in", emoji: "🏨", description: "Check in and ask about amenities"),
        Scenario(id: "shopping", name: "Shopping", emoji: "🛒", description: "Browse and buy items at a store"),
        Scenario(id: "interview", name: "Job Interview", emoji: "👔", description: "Practice professional conversation"),
        Scenario(id: "doctor", name: "Doctor Visit", emoji: "🩺", description: "Describe symptoms and get advice"),
        Scenario(id: "friends", name: "Meeting Friends", emoji: "🎉", description: "Small talk and social conversation"),
        Scenario(id: "phone", name: "Phone Call", emoji: "📞", description: "Make appointments by phone"),
        Scenario(id: "restaurant", name: "Restaurant Order", emoji: "🍽️", description: "Order food and ask about the menu"),
        Scenario(id: "directions", name: "Asking Directions", emoji: "🗺️", description: "Ask for and give directions")
    ]
}
