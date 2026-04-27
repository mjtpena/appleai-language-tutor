import CoreData
import Foundation

@objc(ConversationSession)
public class ConversationSession: NSManagedObject {}

extension ConversationSession {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<ConversationSession> {
        return NSFetchRequest<ConversationSession>(entityName: "ConversationSession")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var language: String?
    @NSManaged public var scenario: String?
    @NSManaged public var messages: String?
    @NSManaged public var xpEarned: Int16
    @NSManaged public var date: Date?
    @NSManaged public var durationSeconds: Int32
}

extension ConversationSession: Identifiable {}
extension ConversationSession: @unchecked Sendable {}
