import SwiftUI

struct XPProgressBar: View {
    let xp: Int32
    var compact: Bool = false

    private var progress: Double {
        Double(xp % 1000) / 1000.0
    }

    private var level: Int {
        max(1, Int(xp / 1000) + 1)
    }

    var body: some View {
        VStack(spacing: compact ? 2 : 6) {
            if !compact {
                HStack {
                    Text("Level \(level)")
                        .font(.subheadline.bold())
                    Spacer()
                    Text("\(xp % 1000)/1000 XP")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.gray.opacity(0.2))
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color(red: 0.96, green: 0.62, blue: 0.04))
                        .frame(width: geo.size.width * progress)
                        .animation(.easeInOut(duration: 0.5), value: progress)
                }
            }
            .frame(height: compact ? 4 : 8)
        }
    }
}
