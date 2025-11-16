import SwiftUI

struct ExerciseListView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        NavigationStack {
            List {
                Section("Recommended") {
                    ForEach(appState.getRecommendedExercises(), id: \.rawValue) { exercise in
                        NavigationLink(destination: exerciseView(for: exercise)) {
                            ExerciseRow(exerciseType: exercise, isRecommended: true)
                        }
                    }
                }

                Section("All Exercises") {
                    ForEach(ExerciseType.allCases, id: \.rawValue) { exercise in
                        if !appState.getRecommendedExercises().contains(exercise) {
                            NavigationLink(destination: exerciseView(for: exercise)) {
                                ExerciseRow(exerciseType: exercise, isRecommended: false)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Exercises")
        }
    }

    @ViewBuilder
    func exerciseView(for type: ExerciseType) -> some View {
        switch type {
        case .thoughtRecord:
            ThoughtRecordView()
        case .behavioralActivation:
            BehavioralActivationView()
        case .cognitiveRestructuring:
            CognitiveRestructuringView()
        case .gratitudeJournal:
            GratitudeJournalView()
        case .worryChallenging:
            WorryChallengeView()
        case .moodTracking:
            MoodTrackingView()
        case .breathingExercise:
            BreathingExerciseView()
        case .progressiveMuscleRelaxation:
            ProgressiveMuscleRelaxationView()
        }
    }
}

struct ExerciseRow: View {
    let exerciseType: ExerciseType
    let isRecommended: Bool

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: exerciseType.icon)
                .font(.title2)
                .foregroundColor(.blue)
                .frame(width: 40)

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(exerciseType.rawValue)
                        .font(.headline)
                    if isRecommended {
                        Image(systemName: "star.fill")
                            .font(.caption)
                            .foregroundColor(.yellow)
                    }
                }

                Text(exerciseType.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ExerciseListView()
        .environmentObject(AppState())
}
