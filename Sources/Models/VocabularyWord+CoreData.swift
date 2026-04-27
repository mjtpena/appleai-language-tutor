import CoreData
import Foundation

@objc(VocabularyWord)
public class VocabularyWord: NSManagedObject {}

extension VocabularyWord {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<VocabularyWord> {
        return NSFetchRequest<VocabularyWord>(entityName: "VocabularyWord")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var language: String?
    @NSManaged public var word: String?
    @NSManaged public var translation: String?
    @NSManaged public var exampleSentence: String?
    @NSManaged public var reviewCount: Int16
    @NSManaged public var nextReviewDate: Date?
    @NSManaged public var masteryLevel: Int16
}

extension VocabularyWord: Identifiable {}
extension VocabularyWord: @unchecked Sendable {}
