import SwiftUI

struct MoodTrackingView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var exercise = MoodTrackingExercise.template
    @State private var selectedEmotion: String = ""

    var body: some View {
        Form {
            Section("Current Mood") {
                VStack(alignment: .leading) {
                    Text("Rate your mood: \(exercise.moodRating)/10")
                        .font(.subheadline)
                    Slider(
                        value: Binding(
                            get: { Double(exercise.moodRating) },
                            set: { exercise.moodRating = Int($0) }
                        ),
                        in: 1...10,
                        step: 1
                    )
                }
            }

            Section("Primary Emotion") {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: 10) {
                    ForEach(MoodTrackingExercise.commonEmotions, id: \.self) { emotion in
                        Button(action: {
                            selectedEmotion = emotion
                            exercise.primaryEmotion = emotion
                        }) {
                            Text(emotion)
                                .font(.subheadline)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(selectedEmotion == emotion ? Color.blue : Color(.systemGray5))
                                .foregroundColor(selectedEmotion == emotion ? .white : .primary)
                                .cornerRadius(8)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }

                if selectedEmotion.isEmpty {
                    TextField("Or type your own...", text: $exercise.primaryEmotion)
                }
            }

            Section("Triggers") {
                TextField(
                    "What triggered this feeling?",
                    text: $exercise.triggers,
                    axis: .vertical
                )
                .lineLimit(3...6)
            }

            Section("Physical Sensations") {
                TextField(
                    "What do you notice in your body?",
                    text: $exercise.physicalSensations,
                    axis: .vertical
                )
                .lineLimit(3...6)
            }

            Section("Coping Used") {
                TextField(
                    "What coping strategies have you used?",
                    text: $exercise.copingUsed,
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
        .navigationTitle("Mood Tracking")
        .navigationBarTitleDisplayMode(.inline)
    }

    func saveExercise() {
        exercise.isCompleted = true
        appState.recordExerciseCompletion(type: .moodTracking)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        MoodTrackingView()
            .environmentObject(AppState())
    }
}
