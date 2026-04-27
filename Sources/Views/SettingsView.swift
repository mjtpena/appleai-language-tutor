import RevenueCat
import SwiftUI

struct SettingsView: View {
    @State private var apiKey: String = ""
    @State private var showSaved = false

    var body: some View {
        NavigationStack {
            Form {
                Section("OpenAI API Key") {
                    SecureField("sk-...", text: $apiKey)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                    Button("Save Key") {
                        OpenAIService.saveAPIKey(apiKey)
                        showSaved = true
                    }
                    .disabled(apiKey.isEmpty)
                }

                Section("Subscription") {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("AI Language Tutor Premium")
                            .font(.headline)
                        Text("Unlimited conversations, all languages, offline vocabulary")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Button("Subscribe — $9.99/week") {
                        // RevenueCat paywall
                    }
                    .foregroundStyle(Color(red: 0.96, green: 0.62, blue: 0.04))
                    Button("Restore Purchases") {
                        Purchases.shared.restorePurchases { _, _ in }
                    }
                    .foregroundStyle(.secondary)
                }

                Section("About") {
                    LabeledContent("Version", value: "1.0")
                    LabeledContent("Languages", value: "10")
                    LabeledContent("Scenarios", value: "10")
                }
            }
            .navigationTitle("Settings")
            .onAppear {
                apiKey = OpenAIService.loadAPIKey() ?? ""
            }
            .alert("Saved", isPresented: $showSaved) {
                Button("OK") {}
            } message: {
                Text("Your API key has been saved.")
            }
        }
    }
}
