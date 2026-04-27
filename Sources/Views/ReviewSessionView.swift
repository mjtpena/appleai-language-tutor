import SwiftUI

struct ReviewSessionView: View {
    let words: [VocabularyWord]
    let vocabVM: VocabularyViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var currentIndex = 0
    @State private var isFlipped = false

    private var currentWord: VocabularyWord? {
        guard currentIndex < words.count else { return nil }
        return words[currentIndex]
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                ProgressView(value: Double(currentIndex), total: Double(max(words.count, 1)))
                    .tint(Color(red: 0.96, green: 0.62, blue: 0.04))
                    .padding(.horizontal)

                Text("\(currentIndex + 1) / \(words.count)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                if let word = currentWord {
                    VocabularyCard(word: word, isFlipped: $isFlipped)
                        .frame(height: 220)
                        .padding(.horizontal)
                        .onTapGesture {
                            withAnimation(.spring(duration: 0.4)) {
                                isFlipped.toggle()
                            }
                        }

                    if isFlipped {
                        VStack(spacing: 12) {
                            Text("How well did you know this?")
                                .font(.headline)
                            HStack(spacing: 12) {
                                ReviewButton(title: "Again", color: .red) {
                                    reviewAndAdvance(word, quality: 1)
                                }
                                ReviewButton(title: "Hard", color: .orange) {
                                    reviewAndAdvance(word, quality: 3)
                                }
                                ReviewButton(title: "Good", color: .green) {
                                    reviewAndAdvance(word, quality: 4)
                                }
                                ReviewButton(title: "Easy", color: .blue) {
                                    reviewAndAdvance(word, quality: 5)
                                }
                            }
                        }
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                    } else {
                        Text("Tap card to reveal")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                } else {
                    VStack(spacing: 16) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 64))
                            .foregroundStyle(.green)
                        Text("Review Complete!")
                            .font(.title2.bold())
                        Text("Great job reviewing \(words.count) words!")
                            .foregroundStyle(.secondary)
                        Button("Done") { dismiss() }
                            .buttonStyle(.borderedProminent)
                    }
                }
                Spacer()
            }
            .padding(.top)
            .navigationTitle("Review")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Close") { dismiss() }
                }
            }
        }
    }

    private func reviewAndAdvance(_ word: VocabularyWord, quality: Int) {
        vocabVM.reviewWord(word, quality: quality)
        isFlipped = false
        withAnimation {
            currentIndex += 1
        }
    }
}

struct ReviewButton: View {
    let title: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline.bold())
                .foregroundStyle(.white)
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(color)
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }
}
