import SwiftUI

struct ProgressiveMuscleRelaxationView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var currentStep = 0
    @State private var isActive = false
    @State private var timer: Timer?

    let muscleGroups = [
        MuscleGroup(name: "Hands", instruction: "Make tight fists with both hands", duration: 5),
        MuscleGroup(name: "Arms", instruction: "Tense your biceps by bending your elbows", duration: 5),
        MuscleGroup(name: "Shoulders", instruction: "Raise your shoulders up towards your ears", duration: 5),
        MuscleGroup(name: "Face", instruction: "Scrunch up your face tightly", duration: 5),
        MuscleGroup(name: "Chest", instruction: "Take a deep breath and hold it", duration: 5),
        MuscleGroup(name: "Stomach", instruction: "Tighten your abdominal muscles", duration: 5),
        MuscleGroup(name: "Legs", instruction: "Tense your thighs and calves", duration: 5),
        MuscleGroup(name: "Feet", instruction: "Curl your toes tightly", duration: 5),
    ]

    var body: some View {
        VStack(spacing: 24) {
            if !isActive && currentStep == 0 {
                // Instructions
                VStack(spacing: 16) {
                    Image(systemName: "figure.mind.and.body")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)

                    Text("Progressive Muscle Relaxation")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text(
                        "This technique involves tensing and then releasing different muscle groups to reduce physical tension and anxiety."
                    )
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Instructions:")
                            .font(.headline)
                        Text("1. Tense each muscle group for 5 seconds")
                        Text("2. Release and relax for 10 seconds")
                        Text("3. Notice the difference between tension and relaxation")
                    }
                    .font(.subheadline)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    .padding(.horizontal)
                }
            } else if currentStep < muscleGroups.count {
                // Active Exercise
                VStack(spacing: 24) {
                    Text("Step \(currentStep + 1) of \(muscleGroups.count)")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text(muscleGroups[currentStep].name)
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text(muscleGroups[currentStep].instruction)
                        .font(.title3)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)

                    if isActive {
                        Text("TENSE")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.red)
                            .padding()
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(12)
                    } else {
                        Text("RELAX")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.green)
                            .padding()
                            .background(Color.green.opacity(0.1))
                            .cornerRadius(12)
                    }
                }
            } else {
                // Completion
                VStack(spacing: 16) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.green)

                    Text("Exercise Complete!")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("Take a moment to notice how your body feels now compared to before.")
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
            }

            Spacer()

            // Control Buttons
            if currentStep < muscleGroups.count {
                if !isActive && currentStep == 0 {
                    Button(action: startExercise) {
                        Text("Begin Exercise")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(12)
                    }
                } else {
                    HStack(spacing: 16) {
                        Button(action: stopExercise) {
                            Text("Stop")
                                .font(.headline)
                                .foregroundColor(.red)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.red.opacity(0.1))
                                .cornerRadius(12)
                        }

                        Button(action: skipToNext) {
                            Text("Next")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .cornerRadius(12)
                        }
                    }
                }
            } else {
                Button(action: completeExercise) {
                    Text("Complete Exercise")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(12)
                }
            }
        }
        .padding()
        .navigationTitle("Muscle Relaxation")
        .navigationBarTitleDisplayMode(.inline)
        .onDisappear {
            timer?.invalidate()
        }
    }

    func startExercise() {
        currentStep = 0
        runMuscleStep()
    }

    func runMuscleStep() {
        guard currentStep < muscleGroups.count else { return }

        // Tense phase
        isActive = true
        timer = Timer.scheduledTimer(
            withTimeInterval: TimeInterval(muscleGroups[currentStep].duration),
            repeats: false
        ) { _ in
            // Relax phase
            isActive = false
            timer = Timer.scheduledTimer(withTimeInterval: 10, repeats: false) { _ in
                currentStep += 1
                if currentStep < muscleGroups.count {
                    runMuscleStep()
                }
            }
        }
    }

    func stopExercise() {
        timer?.invalidate()
        isActive = false
        currentStep = 0
    }

    func skipToNext() {
        timer?.invalidate()
        currentStep += 1
        if currentStep < muscleGroups.count {
            runMuscleStep()
        }
    }

    func completeExercise() {
        appState.recordExerciseCompletion(type: .progressiveMuscleRelaxation)
        dismiss()
    }
}

struct MuscleGroup {
    let name: String
    let instruction: String
    let duration: Int
}

#Preview {
    NavigationStack {
        ProgressiveMuscleRelaxationView()
            .environmentObject(AppState())
    }
}
