import CoreData
import Foundation
import SwiftUI

@MainActor
@Observable
final class LanguageTutorViewModel {
    var selectedLanguage: Language? = Language.all.first
    var progressRecords: [String: LearningProgress] = [:]

    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.context = context
        loadProgress()
    }

    func selectLanguage(_ language: Language) {
        selectedLanguage = language
    }

    func progress(for language: Language) -> LearningProgress? {
        progressRecords[language.id]
    }

    func totalXP(for language: Language) -> Int32 {
        progressRecords[language.id]?.totalXP ?? 0
    }

    func addXP(_ xp: Int16, to language: Language) {
        let record = fetchOrCreateProgress(for: language)
        record.totalXP += Int32(xp)
        updateStreak(for: record)
        save()
        progressRecords[language.id] = record
    }

    func level(for xp: Int32) -> Int {
        max(1, Int(xp / 1000) + 1)
    }

    private func updateStreak(for record: LearningProgress) {
        let now = Date()
        if let last = record.lastPracticeDate {
            let diff = Calendar.current.dateComponents([.day], from: last, to: now).day ?? 0
            if diff == 1 {
                record.currentStreak += 1
                if record.currentStreak > record.longestStreak {
                    record.longestStreak = record.currentStreak
                }
            } else if diff > 1 {
                record.currentStreak = 1
            }
        } else {
            record.currentStreak = 1
            record.longestStreak = max(record.longestStreak, 1)
        }
        record.lastPracticeDate = now
    }

    private func fetchOrCreateProgress(for language: Language) -> LearningProgress {
        if let existing = progressRecords[language.id] {
            return existing
        }
        let req = LearningProgress.fetchRequest()
        req.predicate = NSPredicate(format: "language == %@", language.id)
        if let existing = try? context.fetch(req).first {
            return existing
        }
        let new = LearningProgress(context: context)
        new.id = UUID()
        new.language = language.id
        new.totalXP = 0
        new.currentStreak = 0
        new.longestStreak = 0
        new.lessonsCompleted = 0
        new.wordsLearned = 0
        return new
    }

    private func loadProgress() {
        let req = LearningProgress.fetchRequest()
        let records = (try? context.fetch(req)) ?? []
        for record in records {
            if let lang = record.language {
                progressRecords[lang] = record
            }
        }
    }

    private func save() {
        do {
            try context.save()
        } catch {
            print("Core Data LanguageTutorViewModel save error: \(error)")
        }
    }
}
