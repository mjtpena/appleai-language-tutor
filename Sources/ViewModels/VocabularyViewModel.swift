import CoreData
import Foundation
import SwiftUI

@MainActor
@Observable
final class VocabularyViewModel {
    var words: [VocabularyWord] = []
    var dueWords: [VocabularyWord] = []

    private let context: NSManagedObjectContext
    private var language: String

    init(language: String,
         context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.language = language
        self.context = context
        fetchWords()
    }

    func fetchWords() {
        let req = VocabularyWord.fetchRequest()
        req.predicate = NSPredicate(format: "language == %@", language)
        req.sortDescriptors = [NSSortDescriptor(keyPath: \VocabularyWord.word, ascending: true)]
        words = (try? context.fetch(req)) ?? []

        let now = Date()
        dueWords = words.filter { ($0.nextReviewDate ?? Date.distantPast) <= now }
    }

    func addWord(word: String, translation: String, example: String = "") {
        let trimmed = word.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        // Dedup: skip if word already exists for this language (case-insensitive).
        let lower = trimmed.lowercased()
        if words.contains(where: { $0.word?.lowercased() == lower }) { return }

        let newWord = VocabularyWord(context: context)
        newWord.id = UUID()
        newWord.language = language
        newWord.word = trimmed
        newWord.translation = translation
        newWord.exampleSentence = example
        newWord.reviewCount = 0
        newWord.masteryLevel = 0
        newWord.nextReviewDate = Date()
        save()
        fetchWords()
    }

    func deleteWord(_ word: VocabularyWord) {
        context.delete(word)
        save()
        fetchWords()
    }

    func deleteWords(at offsets: IndexSet) {
        offsets.map { words[$0] }.forEach { context.delete($0) }
        save()
        fetchWords()
    }

    func reviewWord(_ word: VocabularyWord, quality: Int) {
        let interval = SpacedRepetitionService.nextReviewInterval(
            reviewCount: Int(word.reviewCount),
            quality: quality
        )
        word.reviewCount += 1
        word.masteryLevel = SpacedRepetitionService.masteryLevel(from: Int(word.reviewCount), quality: quality)
        word.nextReviewDate = Date().addingTimeInterval(interval)
        save()
        fetchWords()
    }

    private func save() {
        do {
            try context.save()
        } catch {
            print("Core Data VocabularyViewModel save error: \(error)")
        }
    }
}
