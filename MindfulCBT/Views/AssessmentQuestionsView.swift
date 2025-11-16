import SwiftUI

struct AssessmentQuestionsView: View {
    @EnvironmentObject var appState: AppState
    @StateObject private var viewModel = AssessmentViewModel()
    @State private var showResults = false

    var body: some View {
        VStack(spacing: 24) {
            // Progress Bar
            VStack(spacing: 8) {
                ProgressView(value: viewModel.progress)
                    .tint(.blue)

                Text("Question \(viewModel.currentQuestionIndex + 1) of \(viewModel.questions.count)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(.horizontal)

            Spacer()

            // Question
            VStack(spacing: 16) {
                Text("Over the last 2 weeks, how often have you been bothered by:")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)

                Text(viewModel.currentQuestion.text)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }

            Spacer()

            // Response Options
            VStack(spacing: 12) {
                ForEach(ResponseOption.allCases, id: \.rawValue) { option in
                    ResponseButton(
                        option: option,
                        isSelected: viewModel.responses[viewModel.currentQuestion.id] == option
                    ) {
                        viewModel.selectResponse(option)
                    }
                }
            }
            .padding(.horizontal)

            Spacer()

            // Navigation Buttons
            HStack(spacing: 16) {
                if viewModel.canGoBack {
                    Button(action: {
                        viewModel.previousQuestion()
                    }) {
                        HStack {
                            Image(systemName: "chevron.left")
                            Text("Back")
                        }
                        .font(.headline)
                        .foregroundColor(.blue)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(12)
                    }
                }

                Button(action: {
                    if viewModel.isLastQuestion {
                        let result = viewModel.calculateResult()
                        appState.assessmentResult = result
                        showResults = true
                    } else {
                        viewModel.nextQuestion()
                    }
                }) {
                    HStack {
                        Text(viewModel.isLastQuestion ? "See Results" : "Next")
                        if !viewModel.isLastQuestion {
                            Image(systemName: "chevron.right")
                        }
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(viewModel.canGoForward ? Color.blue : Color.gray)
                    .cornerRadius(12)
                }
                .disabled(!viewModel.canGoForward)
            }
            .padding(.horizontal)
            .padding(.bottom)
        }
        .navigationTitle("Assessment")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .navigationDestination(isPresented: $showResults) {
            AssessmentResultsView()
        }
    }
}

struct ResponseButton: View {
    let option: ResponseOption
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Text(option.description)
                    .font(.body)
                Spacer()
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.blue)
                }
            }
            .padding()
            .background(isSelected ? Color.blue.opacity(0.1) : Color(.systemGray6))
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(isSelected ? Color.blue : Color.clear, lineWidth: 2)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    NavigationStack {
        AssessmentQuestionsView()
            .environmentObject(AppState())
    }
}
