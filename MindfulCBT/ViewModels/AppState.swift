import Foundation
import SwiftUI

class AppState: ObservableObject {
    @Published var hasCompletedOnboarding: Bool {
        didSet {
            UserDefaults.standard.set(hasCompletedOnboarding, forKey: "hasCompletedOnboarding")
        }
    }

    @Published var assessmentResult: AssessmentResult? {
        didSet {
            if let result = assessmentResult {
                saveAssessmentResult(result)
            }
        }
    }

    @Published var completedExercises: [String: Int] = [:] // ExerciseType: count

    init() {
        self.hasCompletedOnboarding = UserDefaults.standard.bool(forKey: "hasCompletedOnboarding")
        self.assessmentResult = loadAssessmentResult()
        self.completedExercises = loadCompletedExercises()
    }

    // MARK: - Assessment Result Persistence

    private func saveAssessmentResult(_ result: AssessmentResult) {
        if let encoded = try? JSONEncoder().encode(result) {
            UserDefaults.standard.set(encoded, forKey: "assessmentResult")
        }
    }

    private func loadAssessmentResult() -> AssessmentResult? {
        guard let data = UserDefaults.standard.data(forKey: "assessmentResult"),
              let result = try? JSONDecoder().decode(AssessmentResult.self, from: data)
        else {
            return nil
        }
        return result
    }

    // MARK: - Exercise Tracking

    func recordExerciseCompletion(type: ExerciseType) {
        let key = type.rawValue
        completedExercises[key] = (completedExercises[key] ?? 0) + 1
        saveCompletedExercises()
    }

    private func saveCompletedExercises() {
        UserDefaults.standard.set(completedExercises, forKey: "completedExercises")
    }

    private func loadCompletedExercises() -> [String: Int] {
        UserDefaults.standard.dictionary(forKey: "completedExercises") as? [String: Int] ?? [:]
    }

    // MARK: - Recommendations

    func getRecommendedExercises() -> [ExerciseType] {
        guard let result = assessmentResult else {
            return Array(ExerciseType.allCases.prefix(4))
        }

        let primaryConcern = result.primaryConcern
        var recommended: [ExerciseType] = []

        // Filter exercises based on primary concern
        for exerciseType in ExerciseType.allCases {
            if exerciseType.recommendedFor.contains(primaryConcern) {
                recommended.append(exerciseType)
            }
        }

        // Sort by priority based on severity
        let severity = max(result.anxietySeverity, result.depressionSeverity, by: { a, b in
            severityOrder(a) < severityOrder(b)
        })

        // Prioritize certain exercises based on severity
        if severity == .severe || severity == .moderate {
            // Prioritize mood tracking and thought records
            recommended.sort { a, b in
                let priorityA = exercisePriority(a, for: severity)
                let priorityB = exercisePriority(b, for: severity)
                return priorityA > priorityB
            }
        }

        return recommended
    }

    private func severityOrder(_ severity: Severity) -> Int {
        switch severity {
        case .minimal:
            return 0
        case .mild:
            return 1
        case .moderate:
            return 2
        case .severe:
            return 3
        }
    }

    private func exercisePriority(_ type: ExerciseType, for severity: Severity) -> Int {
        switch type {
        case .moodTracking:
            return 10
        case .thoughtRecord:
            return 9
        case .breathingExercise:
            return severity == .severe ? 8 : 5
        case .cognitiveRestructuring:
            return 7
        case .behavioralActivation:
            return 6
        case .worryChallenging:
            return 5
        case .gratitudeJournal:
            return 4
        case .progressiveMuscleRelaxation:
            return 3
        }
    }

    // MARK: - Reset

    func resetOnboarding() {
        hasCompletedOnboarding = false
        assessmentResult = nil
        UserDefaults.standard.removeObject(forKey: "assessmentResult")
    }
}

// Helper to compare Severity
func max(_ a: Severity, _ b: Severity, by areInIncreasingOrder: (Severity, Severity) -> Bool) -> Severity {
    areInIncreasingOrder(a, b) ? b : a
}
