import SwiftUI

struct VocabularyCard: View {
    let word: VocabularyWord
    @Binding var isFlipped: Bool

    var body: some View {
        ZStack {
            CardFace(text: word.translation ?? "", subtitle: word.exampleSentence ?? "",
                     background: Color(red: 0.22, green: 0.44, blue: 0.64))
                .opacity(isFlipped ? 1 : 0)
                .rotation3DEffect(.degrees(isFlipped ? 0 : -90), axis: (1, 0, 0))

            CardFace(text: word.word ?? "", subtitle: word.language ?? "",
                     background: Color(red: 0.96, green: 0.62, blue: 0.04))
                .opacity(isFlipped ? 0 : 1)
                .rotation3DEffect(.degrees(isFlipped ? 90 : 0), axis: (1, 0, 0))
        }
    }
}

private struct CardFace: View {
    let text: String
    let subtitle: String
    let background: Color

    var body: some View {
        VStack(spacing: 12) {
            Text(text)
                .font(.largeTitle.bold())
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
            if !subtitle.isEmpty {
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .background(background)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: background.opacity(0.4), radius: 8, x: 0, y: 4)
    }
}
