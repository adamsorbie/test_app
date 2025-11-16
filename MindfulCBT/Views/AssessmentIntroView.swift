import SwiftUI

struct AssessmentIntroView: View {
    @State private var showQuestions = false

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            Image(systemName: "list.clipboard.fill")
                .font(.system(size: 60))
                .foregroundColor(.blue)

            VStack(spacing: 16) {
                Text("Quick Assessment")
                    .font(.title)
                    .fontWeight(.bold)

                Text("Let's start with a brief questionnaire to understand how you're feeling. This will help us recommend the most helpful exercises for you.")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }

            VStack(alignment: .leading, spacing: 12) {
                InfoRow(icon: "clock", text: "Takes about 2-3 minutes")
                InfoRow(icon: "lock.shield", text: "Your answers are private")
                InfoRow(icon: "arrow.counterclockwise", text: "You can retake anytime")
            }
            .padding(.horizontal, 32)

            Spacer()

            Button(action: {
                showQuestions = true
            }) {
                Text("Begin Assessment")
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
        .navigationTitle("Assessment")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $showQuestions) {
            AssessmentQuestionsView()
        }
    }
}

struct InfoRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 24)
            Text(text)
                .font(.subheadline)
        }
    }
}

#Preview {
    NavigationStack {
        AssessmentIntroView()
    }
}
