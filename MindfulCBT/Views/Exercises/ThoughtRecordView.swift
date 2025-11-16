import SwiftUI

struct ThoughtRecordView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var exercise = ThoughtRecordExercise.template

    var body: some View {
        Form {
            Section("Situation") {
                TextField("What happened? Where were you?", text: $exercise.situation, axis: .vertical)
                    .lineLimit(3...6)
            }

            Section("Automatic Thought") {
                TextField(
                    "What went through your mind?",
                    text: $exercise.automaticThought,
                    axis: .vertical
                )
                .lineLimit(3...6)
            }

            Section("Emotions") {
                TextField("What emotions did you feel?", text: $exercise.emotions)

                VStack(alignment: .leading) {
                    Text("Intensity: \(exercise.emotionIntensity)/10")
                        .font(.subheadline)
                    Slider(
                        value: Binding(
                            get: { Double(exercise.emotionIntensity) },
                            set: { exercise.emotionIntensity = Int($0) }
                        ),
                        in: 1...10,
                        step: 1
                    )
                }
            }

            Section("Evidence For") {
                TextField(
                    "What evidence supports this thought?",
                    text: $exercise.evidenceFor,
                    axis: .vertical
                )
                .lineLimit(3...6)
            }

            Section("Evidence Against") {
                TextField(
                    "What evidence contradicts this thought?",
                    text: $exercise.evidenceAgainst,
                    axis: .vertical
                )
                .lineLimit(3...6)
            }

            Section("Alternative Thought") {
                TextField(
                    "What's a more balanced way to think about this?",
                    text: $exercise.alternativeThought,
                    axis: .vertical
                )
                .lineLimit(3...6)
            }

            Section("New Emotion Intensity") {
                VStack(alignment: .leading) {
                    Text("How intense are your emotions now? \(exercise.newEmotionIntensity)/10")
                        .font(.subheadline)
                    Slider(
                        value: Binding(
                            get: { Double(exercise.newEmotionIntensity) },
                            set: { exercise.newEmotionIntensity = Int($0) }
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
        .navigationTitle("Thought Record")
        .navigationBarTitleDisplayMode(.inline)
    }

    func saveExercise() {
        exercise.isCompleted = true
        appState.recordExerciseCompletion(type: .thoughtRecord)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        ThoughtRecordView()
            .environmentObject(AppState())
    }
}
