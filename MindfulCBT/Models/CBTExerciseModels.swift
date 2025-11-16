import Foundation

// MARK: - Exercise Types

enum ExerciseType: String, Codable, CaseIterable {
    case thoughtRecord = "Thought Record"
    case behavioralActivation = "Behavioral Activation"
    case cognitiveRestructuring = "Cognitive Restructuring"
    case gratitudeJournal = "Gratitude Journal"
    case worryChallenging = "Worry Challenging"
    case moodTracking = "Mood Tracking"
    case breathingExercise = "Breathing Exercise"
    case progressiveMuscleRelaxation = "Progressive Muscle Relaxation"

    var icon: String {
        switch self {
        case .thoughtRecord:
            return "brain.head.profile"
        case .behavioralActivation:
            return "figure.walk"
        case .cognitiveRestructuring:
            return "arrow.triangle.2.circlepath"
        case .gratitudeJournal:
            return "heart.text.square"
        case .worryChallenging:
            return "exclamationmark.bubble"
        case .moodTracking:
            return "chart.line.uptrend.xyaxis"
        case .breathingExercise:
            return "wind"
        case .progressiveMuscleRelaxation:
            return "figure.mind.and.body"
        }
    }

    var description: String {
        switch self {
        case .thoughtRecord:
            return "Identify and examine automatic thoughts"
        case .behavioralActivation:
            return "Plan activities to improve mood"
        case .cognitiveRestructuring:
            return "Challenge and reframe negative thoughts"
        case .gratitudeJournal:
            return "Focus on positive aspects of life"
        case .worryChallenging:
            return "Evaluate and address worrying thoughts"
        case .moodTracking:
            return "Monitor your emotional patterns"
        case .breathingExercise:
            return "Calm your nervous system"
        case .progressiveMuscleRelaxation:
            return "Release physical tension"
        }
    }

    var recommendedFor: [PrimaryConcern] {
        switch self {
        case .thoughtRecord:
            return [.anxiety, .depression, .mixed]
        case .behavioralActivation:
            return [.depression, .mixed]
        case .cognitiveRestructuring:
            return [.anxiety, .depression, .mixed]
        case .gratitudeJournal:
            return [.depression, .mixed]
        case .worryChallenging:
            return [.anxiety, .mixed]
        case .moodTracking:
            return [.anxiety, .depression, .mixed]
        case .breathingExercise:
            return [.anxiety, .mixed]
        case .progressiveMuscleRelaxation:
            return [.anxiety, .mixed]
        }
    }
}

// MARK: - Exercise Templates

protocol CBTExercise: Identifiable, Codable {
    var id: UUID { get }
    var type: ExerciseType { get }
    var date: Date { get }
    var isCompleted: Bool { get }
}

// MARK: - Thought Record

struct ThoughtRecordExercise: CBTExercise {
    let id: UUID
    let type: ExerciseType = .thoughtRecord
    let date: Date
    var isCompleted: Bool

    var situation: String
    var automaticThought: String
    var emotions: String
    var emotionIntensity: Int // 1-10
    var evidenceFor: String
    var evidenceAgainst: String
    var alternativeThought: String
    var newEmotionIntensity: Int // 1-10

    static var template: ThoughtRecordExercise {
        ThoughtRecordExercise(
            id: UUID(),
            date: Date(),
            isCompleted: false,
            situation: "",
            automaticThought: "",
            emotions: "",
            emotionIntensity: 5,
            evidenceFor: "",
            evidenceAgainst: "",
            alternativeThought: "",
            newEmotionIntensity: 5
        )
    }
}

// MARK: - Behavioral Activation

struct BehavioralActivationExercise: CBTExercise {
    let id: UUID
    let type: ExerciseType = .behavioralActivation
    let date: Date
    var isCompleted: Bool

    var plannedActivity: String
    var anticipatedPleasure: Int // 1-10
    var anticipatedMastery: Int // 1-10
    var actualPleasure: Int // 1-10
    var actualMastery: Int // 1-10
    var reflection: String

    static var template: BehavioralActivationExercise {
        BehavioralActivationExercise(
            id: UUID(),
            date: Date(),
            isCompleted: false,
            plannedActivity: "",
            anticipatedPleasure: 5,
            anticipatedMastery: 5,
            actualPleasure: 5,
            actualMastery: 5,
            reflection: ""
        )
    }
}

// MARK: - Cognitive Restructuring

struct CognitiveRestructuringExercise: CBTExercise {
    let id: UUID
    let type: ExerciseType = .cognitiveRestructuring
    let date: Date
    var isCompleted: Bool

    var negativeThought: String
    var cognitiveDistortions: [String]
    var challengingQuestions: String
    var balancedThought: String
    var actionPlan: String

    static var template: CognitiveRestructuringExercise {
        CognitiveRestructuringExercise(
            id: UUID(),
            date: Date(),
            isCompleted: false,
            negativeThought: "",
            cognitiveDistortions: [],
            challengingQuestions: "",
            balancedThought: "",
            actionPlan: ""
        )
    }

    static let commonDistortions = [
        "All-or-Nothing Thinking",
        "Overgeneralization",
        "Mental Filter",
        "Disqualifying the Positive",
        "Jumping to Conclusions",
        "Magnification/Minimization",
        "Emotional Reasoning",
        "Should Statements",
        "Labeling",
        "Personalization",
    ]
}

// MARK: - Gratitude Journal

struct GratitudeJournalExercise: CBTExercise {
    let id: UUID
    let type: ExerciseType = .gratitudeJournal
    let date: Date
    var isCompleted: Bool

    var gratitudeItems: [String]
    var whyGrateful: String
    var moodBefore: Int // 1-10
    var moodAfter: Int // 1-10

    static var template: GratitudeJournalExercise {
        GratitudeJournalExercise(
            id: UUID(),
            date: Date(),
            isCompleted: false,
            gratitudeItems: ["", "", ""],
            whyGrateful: "",
            moodBefore: 5,
            moodAfter: 5
        )
    }
}

// MARK: - Worry Challenging

struct WorryChallengeExercise: CBTExercise {
    let id: UUID
    let type: ExerciseType = .worryChallenging
    let date: Date
    var isCompleted: Bool

    var worry: String
    var likelihood: Int // 1-10
    var worstCase: String
    var bestCase: String
    var mostLikelyCase: String
    var copingStrategies: String
    var newLikelihood: Int // 1-10

    static var template: WorryChallengeExercise {
        WorryChallengeExercise(
            id: UUID(),
            date: Date(),
            isCompleted: false,
            worry: "",
            likelihood: 5,
            worstCase: "",
            bestCase: "",
            mostLikelyCase: "",
            copingStrategies: "",
            newLikelihood: 5
        )
    }
}

// MARK: - Mood Tracking

struct MoodTrackingExercise: CBTExercise {
    let id: UUID
    let type: ExerciseType = .moodTracking
    let date: Date
    var isCompleted: Bool

    var moodRating: Int // 1-10
    var primaryEmotion: String
    var triggers: String
    var physicalSensations: String
    var copingUsed: String

    static var template: MoodTrackingExercise {
        MoodTrackingExercise(
            id: UUID(),
            date: Date(),
            isCompleted: false,
            moodRating: 5,
            primaryEmotion: "",
            triggers: "",
            physicalSensations: "",
            copingUsed: ""
        )
    }

    static let commonEmotions = [
        "Happy",
        "Sad",
        "Anxious",
        "Angry",
        "Frustrated",
        "Calm",
        "Hopeful",
        "Overwhelmed",
        "Content",
        "Worried",
    ]
}
