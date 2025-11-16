import SwiftUI

struct CognitiveRestructuringView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var exercise = CognitiveRestructuringExercise.template
    @State private var selectedDistortions: Set<String> = []

    var body: some View {
        Form {
            Section("Negative Thought") {
                TextField(
                    "Write down the negative thought you want to challenge",
                    text: $exercise.negativeThought,
                    axis: .vertical
                )
                .lineLimit(3...6)
            }

            Section("Cognitive Distortions") {
                Text("Select any that apply:")
                    .font(.caption)
                    .foregroundColor(.secondary)

                ForEach(CognitiveRestructuringExercise.commonDistortions, id: \.self) { distortion in
                    Button(action: {
                        if selectedDistortions.contains(distortion) {
                            selectedDistortions.remove(distortion)
                        } else {
                            selectedDistortions.insert(distortion)
                        }
                        exercise.cognitiveDistortions = Array(selectedDistortions)
                    }) {
                        HStack {
                            Text(distortion)
                                .foregroundColor(.primary)
                            Spacer()
                            if selectedDistortions.contains(distortion) {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                            }
                        }
                    }
                }
            }

            Section("Challenge the Thought") {
                TextField(
                    "Ask yourself: Is this thought based on facts? What would I tell a friend?",
                    text: $exercise.challengingQuestions,
                    axis: .vertical
                )
                .lineLimit(3...6)
            }

            Section("Balanced Thought") {
                TextField(
                    "Write a more balanced, realistic thought",
                    text: $exercise.balancedThought,
                    axis: .vertical
                )
                .lineLimit(3...6)
            }

            Section("Action Plan") {
                TextField(
                    "What can you do differently based on this new perspective?",
                    text: $exercise.actionPlan,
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
        .navigationTitle("Cognitive Restructuring")
        .navigationBarTitleDisplayMode(.inline)
    }

    func saveExercise() {
        exercise.isCompleted = true
        appState.recordExerciseCompletion(type: .cognitiveRestructuring)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        CognitiveRestructuringView()
            .environmentObject(AppState())
    }
}
