import SwiftUI

struct ConversationView: View {
    let language: Language
    let scenario: Scenario
    let tutorVM: LanguageTutorViewModel

    @State private var conversationVM: ConversationViewModel
    @State private var inputText: String = ""
    @Environment(\.dismiss) private var dismiss

    init(language: Language, scenario: Scenario, tutorVM: LanguageTutorViewModel) {
        self.language = language
        self.scenario = scenario
        self.tutorVM = tutorVM
        self._conversationVM = State(initialValue: ConversationViewModel(language: language, scenario: scenario))
    }

    var body: some View {
        VStack(spacing: 0) {
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(conversationVM.messages) { message in
                            MessageBubble(message: message)
                                .id(message.id)
                        }
                        if conversationVM.isLoading {
                            HStack {
                                TypingIndicator()
                                Spacer()
                            }
                            .padding(.horizontal)
                            .id("typing")
                        }
                    }
                    .padding()
                }
                .scrollDismissesKeyboard(.interactively)
                .onChange(of: conversationVM.messages.count) { _, _ in
                    if let last = conversationVM.messages.last {
                        withAnimation(.easeOut(duration: 0.2)) {
                            proxy.scrollTo(last.id, anchor: .bottom)
                        }
                    }
                }
                .onChange(of: conversationVM.isLoading) { _, loading in
                    if loading {
                        withAnimation(.easeOut(duration: 0.2)) {
                            proxy.scrollTo("typing", anchor: .bottom)
                        }
                    }
                }
            }

            Divider()
            HStack(spacing: 12) {
                TextField("Type your message...", text: $inputText, axis: .vertical)
                    .textFieldStyle(.roundedBorder)
                    .lineLimit(1...4)
                Button {
                    let text = inputText
                    inputText = ""
                    Task { await conversationVM.sendMessage(text) }
                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.title2)
                        .foregroundStyle(inputText.isEmpty ? .gray : Color(red: 0.96, green: 0.62, blue: 0.04))
                }
                .disabled(inputText.isEmpty || conversationVM.isLoading)
            }
            .padding()
            .background(Color(.systemBackground))
        }
        .navigationTitle("\(scenario.emoji) \(language.flag) \(language.name)")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Done") {
                    let xp = max(0, Int16(conversationVM.messages.count * 10))
                    conversationVM.saveSession(xpEarned: xp)
                    tutorVM.addXP(xp, to: language)
                    dismiss()
                }
            }
        }
        .task {
            await conversationVM.startConversation()
        }
        .alert("Error", isPresented: Binding(
            get: { conversationVM.errorMessage != nil },
            set: { if !$0 { conversationVM.errorMessage = nil } }
        )) {
            Button("OK") { conversationVM.errorMessage = nil }
        } message: {
            Text(conversationVM.errorMessage ?? "")
        }
    }
}

struct TypingIndicator: View {
    @State private var animating = false

    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<3, id: \.self) { i in
                Circle()
                    .fill(Color.gray.opacity(0.6))
                    .frame(width: 8, height: 8)
                    .offset(y: animating ? -4 : 0)
                    .animation(.easeInOut(duration: 0.4).repeatForever().delay(Double(i) * 0.15), value: animating)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color(.systemGray5))
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .onAppear { animating = true }
    }
}
