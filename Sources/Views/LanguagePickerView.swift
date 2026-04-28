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

    private var levelProgress: Double {
        Double(xp % 1000) / 1000.0
    }

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.15), lineWidth: 5)
                Circle()
                    .trim(from: 0, to: levelProgress)
                    .stroke(Color(red: 0.96, green: 0.62, blue: 0.04), style: StrokeStyle(lineWidth: 5, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .animation(.easeInOut(duration: 0.6), value: levelProgress)
                Text(language.flag)
                    .font(.system(size: 36))
            }
            .frame(width: 64, height: 64)
            Text(language.name)
                .font(.headline)
                .foregroundStyle(.primary)
            Text(language.nativeName)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text("Lvl \(max(1, Int(xp / 1000) + 1))")
                .font(.caption2.bold())
                .foregroundStyle(Color(red: 0.96, green: 0.62, blue: 0.04))
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 2)
    }
}
