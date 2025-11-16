import Foundation

// MARK: - Assessment Question

struct AssessmentQuestion: Identifiable {
    let id: Int
    let text: String
    let category: QuestionCategory
}

enum QuestionCategory {
    case anxiety
    case depression
    case both
}

// MARK: - Assessment Response

enum ResponseOption: Int, CaseIterable {
    case notAtAll = 0
    case severalDays = 1
    case moreThanHalfDays = 2
    case nearlyEveryDay = 3

    var description: String {
        switch self {
        case .notAtAll:
            return "Not at all"
        case .severalDays:
            return "Several days"
        case .moreThanHalfDays:
            return "More than half the days"
        case .nearlyEveryDay:
            return "Nearly every day"
        }
    }
}

// MARK: - Assessment Result

struct AssessmentResult: Codable {
    let anxietyScore: Int
    let depressionScore: Int
    let date: Date

    var anxietySeverity: Severity {
        Severity.from(score: anxietyScore)
    }

    var depressionSeverity: Severity {
        Severity.from(score: depressionScore)
    }

    var primaryConcern: PrimaryConcern {
        if anxietyScore > depressionScore + 3 {
            return .anxiety
        } else if depressionScore > anxietyScore + 3 {
            return .depression
        } else {
            return .mixed
        }
    }
}

enum Severity: String, Codable {
    case minimal = "Minimal"
    case mild = "Mild"
    case moderate = "Moderate"
    case severe = "Severe"

    static func from(score: Int) -> Severity {
        switch score {
        case 0...4:
            return .minimal
        case 5...9:
            return .mild
        case 10...14:
            return .moderate
        default:
            return .severe
        }
    }

    var color: String {
        switch self {
        case .minimal:
            return "green"
        case .mild:
            return "yellow"
        case .moderate:
            return "orange"
        case .severe:
            return "red"
        }
    }
}

enum PrimaryConcern: String, Codable {
    case anxiety = "Anxiety"
    case depression = "Depression"
    case mixed = "Mixed"
}

// MARK: - Questions Data

struct AssessmentData {
    static let questions: [AssessmentQuestion] = [
        // Anxiety-focused questions (PHQ-style)
        AssessmentQuestion(
            id: 1,
            text: "Feeling nervous, anxious, or on edge",
            category: .anxiety
        ),
        AssessmentQuestion(
            id: 2,
            text: "Not being able to stop or control worrying",
            category: .anxiety
        ),
        AssessmentQuestion(
            id: 3,
            text: "Worrying too much about different things",
            category: .anxiety
        ),
        AssessmentQuestion(
            id: 4,
            text: "Trouble relaxing",
            category: .anxiety
        ),
        AssessmentQuestion(
            id: 5,
            text: "Being so restless that it's hard to sit still",
            category: .anxiety
        ),

        // Depression-focused questions
        AssessmentQuestion(
            id: 6,
            text: "Little interest or pleasure in doing things",
            category: .depression
        ),
        AssessmentQuestion(
            id: 7,
            text: "Feeling down, depressed, or hopeless",
            category: .depression
        ),
        AssessmentQuestion(
            id: 8,
            text: "Trouble falling or staying asleep, or sleeping too much",
            category: .depression
        ),
        AssessmentQuestion(
            id: 9,
            text: "Feeling tired or having little energy",
            category: .depression
        ),
        AssessmentQuestion(
            id: 10,
            text: "Poor appetite or overeating",
            category: .depression
        ),
    ]
}
