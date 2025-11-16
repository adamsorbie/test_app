import SwiftUI

struct BreathingExerciseView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var isActive = false
    @State private var breathPhase: BreathPhase = .inhale
    @State private var cycleCount = 0
    @State private var scale: CGFloat = 1.0
    @State private var timer: Timer?

    enum BreathPhase: String {
        case inhale = "Breathe In"
        case hold = "Hold"
        case exhale = "Breathe Out"
        case rest = "Rest"
    }

    let totalCycles = 5

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            // Instructions
            if !isActive {
                VStack(spacing: 16) {
                    Text("4-7-8 Breathing")
                        .font(.title)
                        .fontWeight(.bold)

                    Text(
                        "This technique helps reduce anxiety and promote relaxation. Breathe in for 4 seconds, hold for 7, exhale for 8."
                    )
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                }
            }

            // Breathing Circle
            ZStack {
                Circle()
                    .stroke(Color.blue.opacity(0.3), lineWidth: 4)
                    .frame(width: 200, height: 200)

                Circle()
                    .fill(Color.blue.opacity(0.3))
                    .frame(width: 200, height: 200)
                    .scaleEffect(scale)

                VStack(spacing: 8) {
                    Text(breathPhase.rawValue)
                        .font(.title2)
                        .fontWeight(.semibold)

                    if isActive {
                        Text("Cycle \(cycleCount + 1) of \(totalCycles)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }

            Spacer()

            // Control Button
            Button(action: {
                if isActive {
                    stopExercise()
                } else {
                    startExercise()
                }
            }) {
                Text(isActive ? "Stop" : "Start Breathing Exercise")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isActive ? Color.red : Color.blue)
                    .cornerRadius(12)
            }
            .padding(.horizontal)

            if cycleCount >= totalCycles {
                Button(action: completeExercise) {
                    Text("Complete Exercise")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(12)
                }
                .padding(.horizontal)
            }
        }
        .padding(.bottom, 32)
        .navigationTitle("Breathing Exercise")
        .navigationBarTitleDisplayMode(.inline)
        .onDisappear {
            timer?.invalidate()
        }
    }

    func startExercise() {
        isActive = true
        cycleCount = 0
        runBreathCycle()
    }

    func stopExercise() {
        isActive = false
        timer?.invalidate()
        scale = 1.0
        breathPhase = .inhale
    }

    func runBreathCycle() {
        guard isActive && cycleCount < totalCycles else {
            isActive = false
            return
        }

        // Inhale (4 seconds)
        breathPhase = .inhale
        withAnimation(.easeInOut(duration: 4)) {
            scale = 1.5
        }

        timer = Timer.scheduledTimer(withTimeInterval: 4, repeats: false) { _ in
            guard isActive else { return }

            // Hold (7 seconds)
            breathPhase = .hold

            timer = Timer.scheduledTimer(withTimeInterval: 7, repeats: false) { _ in
                guard isActive else { return }

                // Exhale (8 seconds)
                breathPhase = .exhale
                withAnimation(.easeInOut(duration: 8)) {
                    scale = 1.0
                }

                timer = Timer.scheduledTimer(withTimeInterval: 8, repeats: false) { _ in
                    guard isActive else { return }

                    // Rest (1 second)
                    breathPhase = .rest

                    timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: false) { _ in
                        cycleCount += 1
                        runBreathCycle()
                    }
                }
            }
        }
    }

    func completeExercise() {
        appState.recordExerciseCompletion(type: .breathingExercise)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        BreathingExerciseView()
            .environmentObject(AppState())
    }
}
