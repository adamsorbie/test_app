import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var appState: AppState
    @State private var showAssessment = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 40) {
                Spacer()

                // App Icon/Logo
                Image(systemName: "brain.head.profile")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)

                // Welcome Text
                VStack(spacing: 16) {
                    Text("Welcome to MindfulCBT")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)

                    Text("Your personal companion for cognitive behavioral therapy exercises")
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                }

                Spacer()

                // Features
                VStack(alignment: .leading, spacing: 20) {
                    FeatureRow(
                        icon: "checkmark.circle.fill",
                        title: "Personalized",
                        description: "Exercises tailored to your needs"
                    )

                    FeatureRow(
                        icon: "lock.fill",
                        title: "Private",
                        description: "Your data stays on your device"
                    )

                    FeatureRow(
                        icon: "chart.line.uptrend.xyaxis",
                        title: "Track Progress",
                        description: "Monitor your mental wellness journey"
                    )
                }
                .padding(.horizontal, 32)

                Spacer()

                // Get Started Button
                Button(action: {
                    showAssessment = true
                }) {
                    Text("Get Started")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 32)
            }
            .navigationDestination(isPresented: $showAssessment) {
                AssessmentIntroView()
            }
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
                .frame(width: 32)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
    }
}

#Preview {
    OnboardingView()
        .environmentObject(AppState())
}
