import SwiftUI

struct GratitudeJournalView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var exercise = GratitudeJournalExercise.template

    var body: some View {
        Form {
            Section("Mood Before") {
                VStack(alignment: .leading) {
                    Text("How are you feeling? \(exercise.moodBefore)/10")
                        .font(.subheadline)
                    Slider(
                        value: Binding(
                            get: { Double(exercise.moodBefore) },
                            set: { exercise.moodBefore = Int($0) }
                        ),
                        in: 1...10,
                        step: 1
                    )
                }
            }

            Section("Three Things You're Grateful For") {
                ForEach(0..<3, id: \.self) { index in
                    TextField(
                        "Item \(index + 1)",
                        text: Binding(
                            get: { exercise.gratitudeItems[index] },
                            set: { exercise.gratitudeItems[index] = $0 }
                        )
                    )
                }
            }

            Section("Why These Matter") {
                TextField(
                    "Why are you grateful for these things?",
                    text: $exercise.whyGrateful,
                    axis: .vertical
                )
                .lineLimit(3...6)
            }

            Section("Mood After") {
                VStack(alignment: .leading) {
                    Text("How are you feeling now? \(exercise.moodAfter)/10")
                        .font(.subheadline)
                    Slider(
                        value: Binding(
                            get: { Double(exercise.moodAfter) },
                            set: { exercise.moodAfter = Int($0) }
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
        .navigationTitle("Gratitude Journal")
        .navigationBarTitleDisplayMode(.inline)
    }

    func saveExercise() {
        exercise.isCompleted = true
        appState.recordExerciseCompletion(type: .gratitudeJournal)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        GratitudeJournalView()
            .environmentObject(AppState())
    }
}
