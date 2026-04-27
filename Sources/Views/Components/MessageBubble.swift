import SwiftUI

struct MessageBubble: View {
    let message: ChatMessage
    private var isUser: Bool { message.role == "user" }

    var body: some View {
        HStack(alignment: .bottom, spacing: 8) {
            if isUser { Spacer(minLength: 60) }

            VStack(alignment: isUser ? .trailing : .leading, spacing: 4) {
                if message.content.contains("💡 Tip:") {
                    let parts = message.content.components(separatedBy: "💡 Tip:")
                    Text(parts[0].trimmingCharacters(in: .whitespacesAndNewlines))
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .background(bubbleColor)
                        .foregroundStyle(isUser ? .white : .primary)
                        .clipShape(RoundedRectangle(cornerRadius: 18))

                    if parts.count > 1 {
                        HStack(spacing: 4) {
                            Text("💡")
                            Text("Tip:").bold() + Text(parts[1])
                        }
                        .font(.caption)
                        .foregroundStyle(Color(red: 0.22, green: 0.47, blue: 0.76))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(red: 0.88, green: 0.94, blue: 1.0))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                } else {
                    Text(message.content)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .background(bubbleColor)
                        .foregroundStyle(isUser ? .white : .primary)
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                }
            }

            if !isUser { Spacer(minLength: 60) }
        }
    }

    private var bubbleColor: Color {
        isUser ? Color(red: 0.96, green: 0.62, blue: 0.04) : Color(.systemGray5)
    }
}
