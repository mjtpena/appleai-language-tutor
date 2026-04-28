import Charts
import SwiftUI

struct AppProgressView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var progressVM: ProgressViewModel

    init() {
        self._progressVM = State(initialValue: ProgressViewModel())
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                if progressVM.progressRecords.isEmpty && progressVM.recentSessions.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "chart.bar")
                            .font(.system(size: 56))
                            .foregroundStyle(Color(red: 0.96, green: 0.62, blue: 0.04).opacity(0.6))
                        Text("Complete your first conversation to see progress")
                            .font(.headline)
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.secondary)
                        Text("Head to the Learn tab to start practicing!")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(40)
                    .frame(maxWidth: .infinity)
                } else {
                    VStack(spacing: 20) {
                        VStack(spacing: 8) {
                            Text("Level \(progressVM.level)")
                                .font(.largeTitle.bold())
                            XPProgressBar(xp: progressVM.xpInCurrentLevel)
                            Text("\(progressVM.totalXP) total XP")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color(.systemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .padding(.horizontal)

                        HStack(spacing: 12) {
                            StatCard(icon: "🔥", title: "Streak", value: "\(progressVM.currentStreak) days")
                            StatCard(icon: "📚", title: "Words", value: "\(progressVM.wordsLearned)")
                            StatCard(icon: "💬", title: "Sessions", value: "\(progressVM.lessonsCompleted)")
                        }
                        .padding(.horizontal)

                        VStack(spacing: 8) {
                            Text("Fluency Score")
                                .font(.headline)
                            FluencyRing(score: progressVM.fluencyScore)
                                .frame(width: 140, height: 140)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color(.systemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .padding(.horizontal)

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Last 7 Days XP")
                                .font(.headline)
                                .padding(.horizontal)
                            Chart(progressVM.dailyXPData) { day in
                                BarMark(
                                    x: .value("Day", day.date, unit: .day),
                                    y: .value("XP", day.xp)
                                )
                                .foregroundStyle(Color(red: 0.96, green: 0.62, blue: 0.04))
                                .cornerRadius(4)
                            }
                            .chartXAxis {
                                AxisMarks(values: .stride(by: .day)) { _ in
                                    AxisValueLabel(format: .dateTime.weekday(.abbreviated))
                                }
                            }
                            .frame(height: 160)
                            .padding(.horizontal)
                        }
                        .padding(.vertical)
                        .background(Color(.systemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .padding(.horizontal)
                    }
                    .padding(.vertical)
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Progress")
            .onAppear { progressVM.fetch() }
        }
    }
}

struct StatCard: View {
    let icon: String
    let title: String
    let value: String

    var body: some View {
        VStack(spacing: 6) {
            Text(icon).font(.title2)
            Text(value).font(.headline)
            Text(title).font(.caption).foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
