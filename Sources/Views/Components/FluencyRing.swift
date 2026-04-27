import SwiftUI

struct FluencyRing: View {
    let score: Double // 0-100

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.gray.opacity(0.2), lineWidth: 12)
            Circle()
                .trim(from: 0, to: score / 100.0)
                .stroke(
                    AngularGradient(
                        colors: [Color(red: 0.96, green: 0.62, blue: 0.04), Color(red: 0.22, green: 0.18, blue: 0.64)],
                        center: .center
                    ),
                    style: StrokeStyle(lineWidth: 12, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: 1.0), value: score)
            VStack(spacing: 2) {
                Text("\(Int(score))")
                    .font(.title.bold())
                Text("Fluency")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
