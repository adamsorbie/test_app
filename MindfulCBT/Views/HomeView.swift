import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Greeting
                    VStack(alignment: .leading, spacing: 8) {
                        Text(greeting)
                            .font(.title)
                            .fontWeight(.bold)

                        Text("How are you feeling today?")
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

                    // Quick Mood Check
                    QuickMoodCard()

                    // Recommended Exercises
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Recommended for You")
                            .font(.headline)
                            .padding(.horizontal)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                ForEach(
                                    appState.getRecommendedExercises().prefix(4),
                                    id: \.rawValue
                                ) { exercise in
                                    NavigationLink(destination: exerciseView(for: exercise)) {
                                        ExerciseCard(exerciseType: exercise)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }
                            .padding(.horizontal)
                        }
                    }

                    // Daily Tip
                    DailyTipCard()
                        .padding(.horizontal)

                    Spacer()
                }
                .padding(.top)
            }
            .navigationTitle("MindfulCBT")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 0..<12:
            return "Good Morning"
        case 12..<17:
            return "Good Afternoon"
        default:
            return "Good Evening"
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

struct QuickMoodCard: View {
    @State private var selectedMood: Int? = nil
    let moods = ["😫", "😔", "😐", "🙂", "😊"]

    var body: some View {
        VStack(spacing: 12) {
            Text("Quick Check-In")
                .font(.headline)

            HStack(spacing: 20) {
                ForEach(0..<5) { index in
                    Button(action: {
                        selectedMood = index
                    }) {
                        Text(moods[index])
                            .font(.title)
                            .padding(8)
                            .background(selectedMood == index ? Color.blue.opacity(0.2) : Color.clear)
                            .cornerRadius(8)
                    }
                }
            }

            if let mood = selectedMood {
                Text(moodDescription(for: mood))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }

    func moodDescription(for index: Int) -> String {
        switch index {
        case 0:
            return "Having a really tough time"
        case 1:
            return "Feeling down"
        case 2:
            return "Doing okay"
        case 3:
            return "Feeling good"
        case 4:
            return "Feeling great!"
        default:
            return ""
        }
    }
}

struct ExerciseCard: View {
    let exerciseType: ExerciseType

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: exerciseType.icon)
                .font(.title)
                .foregroundColor(.blue)

            Text(exerciseType.rawValue)
                .font(.subheadline)
                .fontWeight(.medium)
                .multilineTextAlignment(.center)

            Text(exerciseType.description)
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(width: 150, height: 140)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct DailyTipCard: View {
    let tips = [
        "Remember: Thoughts are not facts. They're mental events that we can observe and evaluate.",
        "Practice self-compassion. Treat yourself as you would treat a good friend.",
        "Small steps lead to big changes. Focus on progress, not perfection.",
        "Your feelings are valid, but they don't have to control your actions.",
        "Taking time for self-care isn't selfish—it's necessary for mental health.",
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "lightbulb.fill")
                    .foregroundColor(.yellow)
                Text("Daily Tip")
                    .font(.headline)
            }

            Text(tips.randomElement() ?? tips[0])
                .font(.body)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.yellow.opacity(0.1))
        .cornerRadius(12)
    }
}

#Preview {
    HomeView()
        .environmentObject({
            let state = AppState()
            state.assessmentResult = AssessmentResult(
                anxietyScore: 10,
                depressionScore: 8,
                date: Date()
            )
            return state
        }())
}
