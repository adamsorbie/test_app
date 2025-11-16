import SwiftUI

struct BehavioralActivationView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var exercise = BehavioralActivationExercise.template

    var body: some View {
        Form {
            Section("Plan Your Activity") {
                TextField(
                    "What activity will you do?",
                    text: $exercise.plannedActivity,
                    axis: .vertical
                )
                .lineLimit(2...4)

                VStack(alignment: .leading) {
                    Text("Anticipated Pleasure: \(exercise.anticipatedPleasure)/10")
                        .font(.subheadline)
                    Slider(
                        value: Binding(
                            get: { Double(exercise.anticipatedPleasure) },
                            set: { exercise.anticipatedPleasure = Int($0) }
                        ),
                        in: 1...10,
                        step: 1
                    )
                }

                VStack(alignment: .leading) {
                    Text("Anticipated Mastery: \(exercise.anticipatedMastery)/10")
                        .font(.subheadline)
                    Slider(
                        value: Binding(
                            get: { Double(exercise.anticipatedMastery) },
                            set: { exercise.anticipatedMastery = Int($0) }
                        ),
                        in: 1...10,
                        step: 1
                    )
                }
            }

            Section("After the Activity") {
                VStack(alignment: .leading) {
                    Text("Actual Pleasure: \(exercise.actualPleasure)/10")
                        .font(.subheadline)
                    Slider(
                        value: Binding(
                            get: { Double(exercise.actualPleasure) },
                            set: { exercise.actualPleasure = Int($0) }
                        ),
                        in: 1...10,
                        step: 1
                    )
                }

                VStack(alignment: .leading) {
                    Text("Actual Mastery: \(exercise.actualMastery)/10")
                        .font(.subheadline)
                    Slider(
                        value: Binding(
                            get: { Double(exercise.actualMastery) },
                            set: { exercise.actualMastery = Int($0) }
                        ),
                        in: 1...10,
                        step: 1
                    )
                }
            }

            Section("Reflection") {
                TextField(
                    "What did you learn? How did it compare to expectations?",
                    text: $exercise.reflection,
                    axis: .vertical
                )
                .lineLimit(3...6)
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
        .navigationTitle("Behavioral Activation")
        .navigationBarTitleDisplayMode(.inline)
    }

    func saveExercise() {
        exercise.isCompleted = true
        appState.recordExerciseCompletion(type: .behavioralActivation)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        BehavioralActivationView()
            .environmentObject(AppState())
    }
}
