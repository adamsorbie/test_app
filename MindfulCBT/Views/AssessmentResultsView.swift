import SwiftUI

struct AssessmentResultsView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                // Header
                VStack(spacing: 16) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.green)

                    Text("Assessment Complete")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("Based on your responses, here's what we found:")
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.top)

                if let result = appState.assessmentResult {
                    // Scores
                    VStack(spacing: 20) {
                        ScoreCard(
                            title: "Anxiety",
                            score: result.anxietyScore,
                            maxScore: 15,
                            severity: result.anxietySeverity
                        )

                        ScoreCard(
                            title: "Depression",
                            score: result.depressionScore,
                            maxScore: 15,
                            severity: result.depressionSeverity
                        )
                    }
                    .padding(.horizontal)

                    // Recommendation
                    VStack(spacing: 12) {
                        Text("Recommended Focus")
                            .font(.headline)

                        Text(recommendationText(for: result))
                            .font(.body)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }

                    // Important Notice
                    NoticeCard()
                        .padding(.horizontal)
                }

                // Continue Button
                Button(action: {
                    appState.hasCompletedOnboarding = true
                }) {
                    Text("Start Your Journey")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                }
                .padding(.horizontal)
                .padding(.bottom, 32)
            }
        }
        .navigationTitle("Results")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
    }

    private func recommendationText(for result: AssessmentResult) -> String {
        switch result.primaryConcern {
        case .anxiety:
            return "We'll focus on exercises that help manage worry and reduce anxiety symptoms."
        case .depression:
            return "We'll focus on exercises that boost mood and increase engagement with positive activities."
        case .mixed:
            return "We'll provide a balanced mix of exercises to address both anxiety and mood concerns."
        }
    }
}

struct ScoreCard: View {
    let title: String
    let score: Int
    let maxScore: Int
    let severity: Severity

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Text(title)
                    .font(.headline)
                Spacer()
                Text(severity.rawValue)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(severityColor)
            }

            ProgressView(value: Double(score), total: Double(maxScore))
                .tint(severityColor)

            HStack {
                Text("Score: \(score)/\(maxScore)")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Spacer()
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }

    var severityColor: Color {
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

struct NoticeCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "info.circle.fill")
                    .foregroundColor(.blue)
                Text("Important")
                    .font(.headline)
            }

            Text("This app is designed as a self-help tool and is not a substitute for professional mental health care. If you're experiencing severe symptoms, please consult with a healthcare provider.")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.blue.opacity(0.1))
        .cornerRadius(12)
    }
}

#Preview {
    NavigationStack {
        AssessmentResultsView()
            .environmentObject({
                let state = AppState()
                state.assessmentResult = AssessmentResult(
                    anxietyScore: 12,
                    depressionScore: 8,
                    date: Date()
                )
                return state
            }())
    }
}
