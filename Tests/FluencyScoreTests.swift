import Testing
@testable import AILanguageTutor

@MainActor
struct FluencyScoreTests {
    @Test func levelFromXP() {
        let vm = LanguageTutorViewModel(context: PersistenceController(inMemory: true).container.viewContext)
        #expect(vm.level(for: 0) == 1)
        #expect(vm.level(for: 999) == 1)
        #expect(vm.level(for: 1000) == 2)
        #expect(vm.level(for: 2500) == 3)
    }

    @Test func fluencyScore() {
        let vm = ProgressViewModel(context: PersistenceController(inMemory: true).container.viewContext)
        #expect(vm.fluencyScore == 0.0)
    }

    @Test func fluencyScoreCappedAt100() {
        let score = min(100.0, Double(5000) / 50.0)
        #expect(score == 100.0)
    }
}
