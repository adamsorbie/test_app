import Foundation
import SwiftUI

class AssessmentViewModel: ObservableObject {
    @Published var currentQuestionIndex: Int = 0
    @Published var responses: [Int: ResponseOption] = [:]
    @Published var isComplete: Bool = false

    let questions = AssessmentData.questions

    var currentQuestion: AssessmentQuestion {
        questions[currentQuestionIndex]
    }

    var progress: Double {
        Double(currentQuestionIndex) / Double(questions.count)
    }

    var canGoBack: Bool {
        currentQuestionIndex > 0
    }

    var canGoForward: Bool {
        responses[currentQuestion.id] != nil
    }

    var isLastQuestion: Bool {
        currentQuestionIndex == questions.count - 1
    }

    func selectResponse(_ response: ResponseOption) {
        responses[currentQuestion.id] = response
    }

    func nextQuestion() {
        if currentQuestionIndex < questions.count - 1 {
            currentQuestionIndex += 1
        } else {
            isComplete = true
        }
    }

    func previousQuestion() {
        if currentQuestionIndex > 0 {
            currentQuestionIndex -= 1
        }
    }

    func calculateResult() -> AssessmentResult {
        var anxietyScore = 0
        var depressionScore = 0

        for question in questions {
            if let response = responses[question.id] {
                switch question.category {
                case .anxiety:
                    anxietyScore += response.rawValue
                case .depression:
                    depressionScore += response.rawValue
                case .both:
                    anxietyScore += response.rawValue
                    depressionScore += response.rawValue
                }
            }
        }

        return AssessmentResult(
            anxietyScore: anxietyScore,
            depressionScore: depressionScore,
            date: Date()
        )
    }

    func reset() {
        currentQuestionIndex = 0
        responses = [:]
        isComplete = false
    }
}
