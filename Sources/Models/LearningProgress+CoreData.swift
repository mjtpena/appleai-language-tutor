import CoreData
import Foundation

@objc(LearningProgress)
public class LearningProgress: NSManagedObject {}

extension LearningProgress {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<LearningProgress> {
        return NSFetchRequest<LearningProgress>(entityName: "LearningProgress")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var language: String?
    @NSManaged public var totalXP: Int32
    @NSManaged public var currentStreak: Int16
    @NSManaged public var longestStreak: Int16
    @NSManaged public var lessonsCompleted: Int32
    @NSManaged public var wordsLearned: Int32
    @NSManaged public var lastPracticeDate: Date?
}

extension LearningProgress: Identifiable {}
extension LearningProgress: @unchecked Sendable {}
