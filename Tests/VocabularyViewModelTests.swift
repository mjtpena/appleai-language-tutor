import CoreData
import Testing
@testable import AILanguageTutor

@MainActor
struct VocabularyViewModelTests {
    private func makeVM() -> VocabularyViewModel {
        let controller = PersistenceController(inMemory: true)
        return VocabularyViewModel(language: "es", context: controller.container.viewContext)
    }

    @Test func addWord() {
        let vm = makeVM()
        vm.addWord(word: "hola", translation: "hello")
        #expect(vm.words.count == 1)
        #expect(vm.words.first?.word == "hola")
    }

    @Test func deleteWord() {
        let vm = makeVM()
        vm.addWord(word: "adios", translation: "goodbye")
        #expect(vm.words.count == 1)
        vm.deleteWord(vm.words[0])
        #expect(vm.words.isEmpty)
    }

    @Test func reviewUpdatesNextDate() {
        let vm = makeVM()
        vm.addWord(word: "gracias", translation: "thank you")
        let word = vm.words[0]
        let before = word.nextReviewDate ?? Date.distantPast
        vm.reviewWord(word, quality: 5)
        let after = vm.words.first?.nextReviewDate ?? Date.distantPast
        #expect(after > before)
    }

    @Test func dueWordsEmpty() {
        let vm = makeVM()
        vm.addWord(word: "bueno", translation: "good")
        vm.reviewWord(vm.words[0], quality: 5)
        vm.fetchWords()
        #expect(vm.dueWords.isEmpty)
    }
}
