import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var appState: AppState
    @State private var showResetAlert = false
    @State private var showRetakeAssessment = false

    var body: some View {
        NavigationStack {
            List {
                Section("Assessment") {
                    Button(action: {
                        showRetakeAssessment = true
                    }) {
                        HStack {
                            Image(systemName: "arrow.counterclockwise")
                                .foregroundColor(.blue)
                            Text("Retake Assessment")
                                .foregroundColor(.primary)
                        }
                    }

                    if let result = appState.assessmentResult {
                        HStack {
                            Text("Last taken")
                            Spacer()
                            Text(result.date.formatted(date: .abbreviated, time: .omitted))
                                .foregroundColor(.secondary)
                        }
                    }
                }

                Section("About") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }

                    NavigationLink(destination: AboutView()) {
                        Text("About CBT")
                    }

                    NavigationLink(destination: ResourcesView()) {
                        Text("Mental Health Resources")
                    }
                }

                Section("Data") {
                    Button(action: {
                        showResetAlert = true
                    }) {
                        HStack {
                            Image(systemName: "trash")
                                .foregroundColor(.red)
                            Text("Reset All Data")
                                .foregroundColor(.red)
                        }
                    }
                }

                Section {
                    Text(
                        "This app is not a substitute for professional mental health care. If you're experiencing severe symptoms, please consult with a healthcare provider."
                    )
                    .font(.caption)
                    .foregroundColor(.secondary)
                }
            }
            .navigationTitle("Settings")
            .alert("Reset All Data", isPresented: $showResetAlert) {
                Button("Cancel", role: .cancel) {}
                Button("Reset", role: .destructive) {
                    resetAllData()
                }
            } message: {
                Text(
                    "This will delete all your progress and assessment results. This action cannot be undone."
                )
            }
            .sheet(isPresented: $showRetakeAssessment) {
                NavigationStack {
                    AssessmentQuestionsView()
                        .toolbar {
                            ToolbarItem(placement: .cancellationAction) {
                                Button("Cancel") {
                                    showRetakeAssessment = false
                                }
                            }
                        }
                }
            }
        }
    }

    func resetAllData() {
        UserDefaults.standard.removeObject(forKey: "completedExercises")
        appState.completedExercises = [:]
        appState.resetOnboarding()
    }
}

struct AboutView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("What is CBT?")
                    .font(.title2)
                    .fontWeight(.bold)

                Text(
                    "Cognitive Behavioral Therapy (CBT) is a type of psychotherapy that helps people identify and change negative thought patterns and behaviors. It's based on the idea that our thoughts, feelings, and actions are interconnected."
                )

                Text("Core Principles")
                    .font(.headline)

                VStack(alignment: .leading, spacing: 12) {
                    BulletPoint(text: "Thoughts influence feelings and behaviors")
                    BulletPoint(text: "Negative thought patterns can be identified and changed")
                    BulletPoint(text: "New coping skills can be learned and practiced")
                    BulletPoint(text: "Present-focused and goal-oriented")
                }

                Text("How This App Helps")
                    .font(.headline)

                Text(
                    "This app provides structured exercises based on CBT principles. Regular practice of these exercises can help you:"
                )

                VStack(alignment: .leading, spacing: 12) {
                    BulletPoint(text: "Recognize automatic negative thoughts")
                    BulletPoint(text: "Challenge unhelpful thinking patterns")
                    BulletPoint(text: "Develop healthier coping strategies")
                    BulletPoint(text: "Track your mood and progress")
                    BulletPoint(text: "Build resilience over time")
                }
            }
            .padding()
        }
        .navigationTitle("About CBT")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct BulletPoint: View {
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Text("•")
                .foregroundColor(.blue)
            Text(text)
        }
    }
}

struct ResourcesView: View {
    var body: some View {
        List {
            Section("Crisis Resources") {
                ResourceRow(
                    title: "National Suicide Prevention Lifeline",
                    detail: "988 (US)",
                    icon: "phone.fill"
                )
                ResourceRow(
                    title: "Crisis Text Line",
                    detail: "Text HOME to 741741",
                    icon: "message.fill"
                )
            }

            Section("Professional Help") {
                ResourceRow(
                    title: "Find a Therapist",
                    detail: "psychologytoday.com",
                    icon: "person.fill"
                )
                ResourceRow(
                    title: "Talk to Your Doctor",
                    detail: "Primary care provider",
                    icon: "stethoscope"
                )
            }

            Section("Self-Help Resources") {
                ResourceRow(
                    title: "Mindfulness Apps",
                    detail: "Headspace, Calm, Insight Timer",
                    icon: "brain.head.profile"
                )
                ResourceRow(
                    title: "CBT Workbooks",
                    detail: "Available at bookstores and libraries",
                    icon: "book.fill"
                )
            }

            Section {
                Text(
                    "If you're in immediate danger or experiencing a mental health crisis, please contact emergency services (911 in the US) or go to your nearest emergency room."
                )
                .font(.caption)
                .foregroundColor(.secondary)
            }
        }
        .navigationTitle("Resources")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct ResourceRow: View {
    let title: String
    let detail: String
    let icon: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 24)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                Text(detail)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(AppState())
}
