import SwiftUI

struct WorryChallengeView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var exercise = WorryChallengeExercise.template

    var body: some View {
        Form {
            Section("Your Worry") {
                TextField("What are you worried about?", text: $exercise.worry, axis: .vertical)
                    .lineLimit(3...6)

                VStack(alignment: .leading) {
                    Text("How likely does this feel? \(exercise.likelihood)/10")
                        .font(.subheadline)
                    Slider(
                        value: Binding(
                            get: { Double(exercise.likelihood) },
                            set: { exercise.likelihood = Int($0) }
                        ),
                        in: 1...10,
                        step: 1
                    )
                }
            }

            Section("Worst Case") {
                TextField(
                    "What's the worst that could happen?",
                    text: $exercise.worstCase,
                    axis: .vertical
                )
                .lineLimit(3...6)
            }

            Section("Best Case") {
                TextField(
                    "What's the best that could happen?",
                    text: $exercise.bestCase,
                    axis: .vertical
                )
                .lineLimit(3...6)
            }

            Section("Most Likely Case") {
                TextField(
                    "What's most likely to happen?",
                    text: $exercise.mostLikelyCase,
                    axis: .vertical
                )
                .lineLimit(3...6)
            }

            Section("Coping Strategies") {
                TextField(
                    "How could you cope if this happened?",
                    text: $exercise.copingStrategies,
                    axis: .vertical
                )
                .lineLimit(3...6)
            }

            Section("Re-evaluate") {
                VStack(alignment: .leading) {
                    Text("How likely does this feel now? \(exercise.newLikelihood)/10")
                        .font(.subheadline)
                    Slider(
                        value: Binding(
                            get: { Double(exercise.newLikelihood) },
                            set: { exercise.newLikelihood = Int($0) }
                        ),
                        in: 1...10,
                        step: 1
                    )
                }
            }

            Section {
                Button(action: saveExercise) {
                    Text("Complete Exercise")
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.white)
                }
                .listRowBackground(Color.blue)
            }
        }
        .navigationTitle("Worry Challenge")
        .navigationBarTitleDisplayMode(.inline)
    }

    func saveExercise() {
        exercise.isCompleted = true
        appState.recordExerciseCompletion(type: .worryChallenging)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        WorryChallengeView()
            .environmentObject(AppState())
    }
}
