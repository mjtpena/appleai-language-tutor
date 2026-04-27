import CoreData
import Foundation
import SwiftUI

struct DailyXP: Identifiable {
    let id: UUID = UUID()
    let date: Date
    let xp: Int32
}

@MainActor
@Observable
final class ProgressViewModel {
    var progressRecords: [LearningProgress] = []
    var recentSessions: [ConversationSession] = []
    var dailyXPData: [DailyXP] = []

    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.context = context
        fetch()
    }

    var totalXP: Int32 {
        progressRecords.reduce(0) { $0 + $1.totalXP }
    }

    var currentStreak: Int16 {
        progressRecords.map(\.currentStreak).max() ?? 0
    }

    var longestStreak: Int16 {
        progressRecords.map(\.longestStreak).max() ?? 0
    }

    var wordsLearned: Int32 {
        progressRecords.reduce(0) { $0 + $1.wordsLearned }
    }

    var lessonsCompleted: Int32 {
        progressRecords.reduce(0) { $0 + $1.lessonsCompleted }
    }

    var level: Int {
        max(1, Int(totalXP / 1000) + 1)
    }

    var xpInCurrentLevel: Int32 {
        totalXP % 1000
    }

    var fluencyScore: Double {
        min(100.0, Double(totalXP) / 50.0)
    }

    func fetch() {
        let req = LearningProgress.fetchRequest()
        progressRecords = (try? context.fetch(req)) ?? []

        let sessionReq = ConversationSession.fetchRequest()
        sessionReq.sortDescriptors = [NSSortDescriptor(keyPath: \ConversationSession.date, ascending: false)]
        sessionReq.fetchLimit = 20
        recentSessions = (try? context.fetch(sessionReq)) ?? []

        buildDailyXPData()
    }

    private func buildDailyXPData() {
        var data: [DailyXP] = []
        let calendar = Calendar.current
        for daysBack in (0..<7).reversed() {
            let date = calendar.date(byAdding: .day, value: -daysBack, to: Date()) ?? Date()
            let dayStart = calendar.startOfDay(for: date)
            let dayEnd = calendar.date(byAdding: .day, value: 1, to: dayStart) ?? date
            let xp = recentSessions
                .filter { s in
                    guard let d = s.date else { return false }
                    return d >= dayStart && d < dayEnd
                }
                .reduce(Int32(0)) { $0 + Int32($1.xpEarned) }
            data.append(DailyXP(date: date, xp: xp))
        }
        dailyXPData = data
    }
}
