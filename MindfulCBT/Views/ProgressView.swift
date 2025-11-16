import SwiftUI

struct ProgressView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Assessment Summary
                    if let result = appState.assessmentResult {
                        AssessmentSummaryCard(result: result)
                    }

                    // Exercise Completion Stats
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Exercise Completion")
                            .font(.headline)
                            .padding(.horizontal)

                        LazyVGrid(
                            columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible()),
                            ],
                            spacing: 16
                        ) {
                            ForEach(ExerciseType.allCases, id: \.rawValue) { exerciseType in
                                ExerciseStatCard(
                                    exerciseType: exerciseType,
                                    count: appState.completedExercises[exerciseType.rawValue] ?? 0
                                )
                            }
                        }
                        .padding(.horizontal)
                    }

                    // Total Exercises
                    TotalExercisesCard(total: totalExercises)
                        .padding(.horizontal)

                    Spacer()
                }
                .padding(.top)
            }
            .navigationTitle("Progress")
        }
    }

    var totalExercises: Int {
        appState.completedExercises.values.reduce(0, +)
    }
}

struct AssessmentSummaryCard: View {
    let result: AssessmentResult

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Text("Latest Assessment")
                    .font(.headline)
                Spacer()
                Text(result.date.formatted(date: .abbreviated, time: .omitted))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            HStack(spacing: 20) {
                VStack(spacing: 4) {
                    Text("Anxiety")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(result.anxietyScore)")
                        .font(.title2)
                        .fontWeight(.bold)
                    Text(result.anxietySeverity.rawValue)
                        .font(.caption)
                        .foregroundColor(severityColor(result.anxietySeverity))
                }

                Divider()
                    .frame(height: 50)

                VStack(spacing: 4) {
                    Text("Depression")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(result.depressionScore)")
                        .font(.title2)
                        .fontWeight(.bold)
                    Text(result.depressionSeverity.rawValue)
                        .font(.caption)
                        .foregroundColor(severityColor(result.depressionSeverity))
                }
            }

            Text("Focus: \(result.primaryConcern.rawValue)")
                .font(.subheadline)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.blue.opacity(0.1))
                .cornerRadius(8)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }

    func severityColor(_ severity: Severity) -> Color {
        switch severity {
        case .minimal:
            return .green
        case .mild:
            return .yellow
        case .moderate:
            return .orange
        case .severe:
            return .red
        }
    }
}

struct ExerciseStatCard: View {
    let exerciseType: ExerciseType
    let count: Int

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: exerciseType.icon)
                .font(.title2)
                .foregroundColor(.blue)

            Text("\(count)")
                .font(.title3)
                .fontWeight(.bold)

            Text(exerciseType.rawValue)
                .font(.caption)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct TotalExercisesCard: View {
    let total: Int

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Total Exercises Completed")
                    .font(.headline)
                Text("Keep up the great work!")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Text("\(total)")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.blue)
        }
        .padding()
        .background(Color.blue.opacity(0.1))
        .cornerRadius(12)
    }
}

#Preview {
    ProgressView()
        .environmentObject({
            let state = AppState()
            state.assessmentResult = AssessmentResult(
                anxietyScore: 10,
                depressionScore: 7,
                date: Date()
            )
            state.completedExercises = [
                "Thought Record": 5,
                "Mood Tracking": 12,
                "Breathing Exercise": 8,
            ]
            return state
        }())
}
