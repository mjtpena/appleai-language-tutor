import SwiftUI

struct VocabularyView: View {
    let language: Language
    @State private var vocabVM: VocabularyViewModel
    @State private var showingAddWord = false
    @State private var showingReview = false
    @State private var newWord = ""
    @State private var newTranslation = ""

    init(language: Language) {
        self.language = language
        self._vocabVM = State(initialValue: VocabularyViewModel(language: language.id))
    }

    var body: some View {
        List {
            if !vocabVM.dueWords.isEmpty {
                Section {
                    Button {
                        showingReview = true
                    } label: {
                        HStack {
                            Image(systemName: "brain.head.profile")
                                .foregroundStyle(.orange)
                            Text("\(vocabVM.dueWords.count) words due for review")
                                .foregroundStyle(.primary)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.secondary)
                        }
                    }
                } header: {
                    Text("Due for Review")
                }
            }

            Section("My Words") {
                if vocabVM.words.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "text.bubble")
                            .font(.system(size: 40))
                            .foregroundStyle(.secondary)
                        Text("Start a conversation to build vocabulary")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                    .listRowBackground(Color.clear)
                } else {
                    ForEach(vocabVM.words) { word in
                        VocabularyWordRow(word: word)
                    }
                    .onDelete { offsets in
                        vocabVM.deleteWords(at: offsets)
                    }
                }
            }
        }
        .navigationTitle("\(language.flag) Vocabulary")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showingAddWord = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showingAddWord) {
            AddWordSheet(word: $newWord, translation: $newTranslation) {
                vocabVM.addWord(word: newWord, translation: newTranslation)
                newWord = ""
                newTranslation = ""
                showingAddWord = false
            }
        }
        .sheet(isPresented: $showingReview) {
            ReviewSessionView(words: vocabVM.dueWords, vocabVM: vocabVM)
        }
    }
}

struct VocabularyWordRow: View {
    let word: VocabularyWord

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(word.word ?? "")
                    .font(.headline)
                Text(word.translation ?? "")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            MasteryDots(level: Int(word.masteryLevel))
        }
    }
}

struct MasteryDots: View {
    let level: Int

    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<5, id: \.self) { i in
                Circle()
                    .fill(i < level ? Color(red: 0.96, green: 0.62, blue: 0.04) : Color.gray.opacity(0.3))
                    .frame(width: 8, height: 8)
            }
        }
    }
}

struct AddWordSheet: View {
    @Binding var word: String
    @Binding var translation: String
    let onAdd: () -> Void
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("New Word") {
                    TextField("Word", text: $word)
                    TextField("Translation", text: $translation)
                }
            }
            .navigationTitle("Add Word")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add") {
                        onAdd()
                    }
                    .disabled(word.isEmpty || translation.isEmpty)
                }
            }
        }
    }
}
