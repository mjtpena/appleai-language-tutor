import SwiftUI

struct ScenarioPickerView: View {
    let language: Language
    let tutorVM: LanguageTutorViewModel
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(Scenario.all) { scenario in
                    NavigationLink {
                        ConversationView(language: language, scenario: scenario, tutorVM: tutorVM)
                    } label: {
                        ScenarioCard(scenario: scenario)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("\(language.flag) \(language.name)")
        .navigationBarTitleDisplayMode(.large)
    }
}

struct ScenarioCard: View {
    let scenario: Scenario

    var body: some View {
        VStack(spacing: 10) {
            Text(scenario.emoji)
                .font(.system(size: 40))
            Text(scenario.name)
                .font(.headline)
                .multilineTextAlignment(.center)
            Text(scenario.description)
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 2)
    }
}
