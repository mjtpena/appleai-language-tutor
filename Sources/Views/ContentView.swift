import SwiftUI

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var tutorVM: LanguageTutorViewModel

    init() {
        let vm = LanguageTutorViewModel()
        self._tutorVM = State(initialValue: vm)
    }

    var body: some View {
        TabView {
            LearnTab(tutorVM: tutorVM)
                .tabItem { Label("Learn", systemImage: "graduationcap.fill") }
            ConverseTab(tutorVM: tutorVM)
                .tabItem { Label("Converse", systemImage: "message.fill") }
            VocabularyTab(tutorVM: tutorVM)
                .tabItem { Label("Vocabulary", systemImage: "text.book.closed.fill") }
            AppProgressView()
                .tabItem { Label("Progress", systemImage: "chart.bar.fill") }
            SettingsView()
                .tabItem { Label("Settings", systemImage: "gear") }
        }
        .tint(Color(red: 0.96, green: 0.62, blue: 0.04))
    }
}

// MARK: - Learn Tab
struct LearnTab: View {
    let tutorVM: LanguageTutorViewModel

    var body: some View {
        NavigationStack {
            LanguagePickerView(tutorVM: tutorVM)
                .navigationTitle("Learn")
        }
    }
}

// MARK: - Converse Tab
struct ConverseTab: View {
    let tutorVM: LanguageTutorViewModel

    var body: some View {
        NavigationStack {
            LanguagePickerView(tutorVM: tutorVM, navigatesToConverse: true)
                .navigationTitle("Converse")
        }
    }
}

// MARK: - Vocabulary Tab
struct VocabularyTab: View {
    let tutorVM: LanguageTutorViewModel

    var body: some View {
        NavigationStack {
            if let language = tutorVM.selectedLanguage {
                VocabularyView(language: language)
                    .navigationTitle("Vocabulary")
            } else {
                Text("Select a language first")
                    .navigationTitle("Vocabulary")
            }
        }
    }
}
