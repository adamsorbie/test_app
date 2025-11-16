# MindfulCBT

A SwiftUI iOS app that provides cognitive behavioral therapy (CBT) exercises to help users manage anxiety and depression.

## Features

### Personalized Assessment
- 10-question anxiety/depression screening based on PHQ-style questionnaires
- Automatic scoring and severity assessment
- Personalized exercise recommendations based on results

### CBT Exercise Templates
- **Thought Record** - Identify and challenge automatic negative thoughts
- **Behavioral Activation** - Plan and track mood-boosting activities
- **Cognitive Restructuring** - Challenge cognitive distortions
- **Gratitude Journal** - Focus on positive aspects of life
- **Worry Challenging** - Evaluate and address worrying thoughts
- **Mood Tracking** - Monitor emotional patterns
- **Breathing Exercise** - 4-7-8 breathing technique for relaxation
- **Progressive Muscle Relaxation** - Release physical tension

### Clean & Minimal UI
- Intuitive onboarding flow
- Tab-based navigation
- Progress tracking
- Mental health resources

## Requirements

- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+

## Project Structure

```
MindfulCBT/
├── MindfulCBTApp.swift          # App entry point
├── ContentView.swift            # Main content router
├── Models/
│   ├── AssessmentModels.swift   # Assessment questions and results
│   └── CBTExerciseModels.swift  # Exercise templates
├── ViewModels/
│   ├── AppState.swift           # Global app state
│   └── AssessmentViewModel.swift # Assessment logic
├── Views/
│   ├── OnboardingView.swift     # Welcome screen
│   ├── AssessmentIntroView.swift
│   ├── AssessmentQuestionsView.swift
│   ├── AssessmentResultsView.swift
│   ├── MainTabView.swift        # Main navigation
│   ├── HomeView.swift           # Dashboard
│   ├── ExerciseListView.swift   # All exercises
│   ├── ProgressView.swift       # Stats and history
│   ├── SettingsView.swift       # App settings
│   └── Exercises/               # Individual exercise views
│       ├── ThoughtRecordView.swift
│       ├── BehavioralActivationView.swift
│       ├── CognitiveRestructuringView.swift
│       ├── GratitudeJournalView.swift
│       ├── WorryChallengeView.swift
│       ├── MoodTrackingView.swift
│       ├── BreathingExerciseView.swift
│       └── ProgressiveMuscleRelaxationView.swift
└── Resources/
```

## Getting Started

1. Clone the repository
2. Open `MindfulCBT.xcodeproj` in Xcode (or create a new Xcode project and add these files)
3. Build and run on iOS Simulator or device

## Important Disclaimer

This app is designed as a self-help tool and is **not a substitute for professional mental health care**. If you're experiencing severe symptoms, please consult with a healthcare provider.

### Crisis Resources
- **National Suicide Prevention Lifeline**: 988 (US)
- **Crisis Text Line**: Text HOME to 741741
- **Emergency Services**: 911

## Future Enhancements

- [ ] Data persistence with Core Data or SwiftData
- [ ] Export exercise history
- [ ] Reminders and notifications
- [ ] Charts and trend visualization
- [ ] iCloud sync
- [ ] Dark mode support
- [ ] Accessibility improvements
- [ ] Localization

## License

This project is for educational purposes.
