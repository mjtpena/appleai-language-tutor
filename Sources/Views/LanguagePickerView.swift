import SwiftUI

struct LanguagePickerView: View {
    let tutorVM: LanguageTutorViewModel
    var navigatesToConverse: Bool = false
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(Language.all) { language in
                    NavigationLink {
                        ScenarioPickerView(language: language, tutorVM: tutorVM)
                    } label: {
                        LanguageCard(language: language, xp: tutorVM.totalXP(for: language))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
    }
}

struct LanguageCard: View {
    let language: Language
    let xp: Int32

    var body: some View {
        VStack(spacing: 8) {
            Text(language.flag)
                .font(.system(size: 48))
            Text(language.name)
                .font(.headline)
                .foregroundStyle(.primary)
            Text(language.nativeName)
                .font(.caption)
                .foregroundStyle(.secondary)
            XPProgressBar(xp: xp, compact: true)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 2)
    }
}
