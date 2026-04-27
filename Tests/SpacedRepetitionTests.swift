import Testing
@testable import AILanguageTutor

struct SpacedRepetitionTests {
    @Test func resetOnPoorQuality() {
        let interval = SpacedRepetitionService.nextReviewInterval(reviewCount: 5, quality: 2)
        #expect(interval == 60 * 60)
    }

    @Test func firstReview() {
        let interval = SpacedRepetitionService.nextReviewInterval(reviewCount: 0, quality: 4)
        #expect(interval == 60 * 60 * 24)
    }

    @Test func secondReview() {
        let interval = SpacedRepetitionService.nextReviewInterval(reviewCount: 1, quality: 4)
        #expect(interval == 60 * 60 * 24 * 6)
    }

    @Test func masteryIncreases() {
        let mastery = SpacedRepetitionService.masteryLevel(from: 3, quality: 4)
        #expect(mastery == 3)
    }

    @Test func masteryResetOnFail() {
        let mastery = SpacedRepetitionService.masteryLevel(from: 3, quality: 1)
        #expect(mastery == 2)
    }

    @Test func masteryMaxFive() {
        let mastery = SpacedRepetitionService.masteryLevel(from: 10, quality: 5)
        #expect(mastery == 5)
    }
}
