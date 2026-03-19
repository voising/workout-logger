import SwiftUI

struct ActiveSessionView: View {
    let session: WorkoutSession

    @Environment(SessionManager.self) private var sessionManager
    @State private var viewModel = ActiveSessionViewModel()
    @State private var elapsedTime: TimeInterval = 0
    @State private var timer: Timer?

    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.lg) {
                    sessionHeader
                    exerciseList
                    Spacer(minLength: 100)
                }
                .padding(.horizontal, Spacing.lg)
                .padding(.top, Spacing.md)
            }
            .refreshable {
                // Trigger UI refresh
            }

            // Mic FAB
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    MicButton(state: .idle) {
                        viewModel.showVoiceInput = true
                    }
                    .accessibilityLabel("Start voice input")
                    Spacer()
                }
                .padding(.bottom, Spacing.xl)
            }
        }
        .navigationTitle("Workout")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("End") {
                    viewModel.showEndConfirmation = true
                }
                .foregroundStyle(Color.error)
                .fontWeight(.semibold)
                .accessibilityLabel("End workout")
            }
        }
        .confirmationDialog("End this workout?", isPresented: $viewModel.showEndConfirmation) {
            Button("End Workout", role: .destructive) {
                sessionManager.endSession()
                AppHaptic.medium()
            }
            Button("Cancel", role: .cancel) {}
        }
        .fullScreenCover(isPresented: $viewModel.showVoiceInput) {
            VoiceInputSheet {
                viewModel.showVoiceInput = false
            }
        }
        .toast(isPresented: $viewModel.showToast, message: viewModel.toastMessage, style: viewModel.toastStyle)
        .onAppear { startTimer() }
        .onDisappear { stopTimer() }
    }

    // MARK: - Session Header

    private var sessionHeader: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack {
                if let muscleGroup = session.muscleGroup {
                    TagBadge(muscleGroup)
                }
                Spacer()
                Text(formattedDuration)
                    .font(AppFont.statMedium)
                    .foregroundStyle(Color.textSecondary)
            }

            HStack(spacing: Spacing.lg) {
                statItem(value: "\(session.exercises.count)", label: "exercises")
                statItem(value: "\(session.totalSets)", label: "sets")
                if session.totalVolume > 0 {
                    statItem(
                        value: session.totalVolume.formatted(.number.precision(.fractionLength(0))),
                        label: "volume"
                    )
                }
            }
        }
    }

    private func statItem(value: String, label: String) -> some View {
        VStack(spacing: Spacing.xxs) {
            Text(value)
                .font(AppFont.statMedium)
                .foregroundStyle(Color.textPrimary)
            Text(label)
                .font(AppFont.caption)
                .foregroundStyle(Color.textSecondary)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(value) \(label)")
    }

    // MARK: - Exercise List

    private var exerciseList: some View {
        VStack(spacing: Spacing.md) {
            if session.exercises.isEmpty {
                EmptyStateView(
                    icon: AppIcon.mic,
                    title: "No exercises yet",
                    message: "Tap the mic and say your first set!"
                )
                .padding(.top, Spacing.xxxl)
            } else {
                ForEach(session.exercises.sorted(by: { $0.order < $1.order })) { exercise in
                    ExerciseCard(
                        name: exercise.name.capitalized,
                        totalReps: exercise.totalReps,
                        totalVolume: exercise.totalVolume > 0 ? exercise.totalVolume : nil,
                        sets: exercise.sortedSets.map { setLog in
                            SetChipData(
                                id: setLog.id,
                                setNumber: setLog.setNumber,
                                reps: setLog.reps,
                                weight: setLog.weight,
                                unit: setLog.weightUnit.label
                            )
                        },
                        isExpanded: viewModel.isExpanded(exercise.id),
                        onTap: { viewModel.toggleExpanded(exercise.id) }
                    )
                    .transition(.chipAppear)
                    .animation(.spring, value: exercise.sets.count)
                }
                .animation(.spring, value: session.exercises.count)
            }
        }
    }

    // MARK: - Timer

    private var formattedDuration: String {
        let minutes = Int(elapsedTime) / 60
        let hours = minutes / 60
        let mins = minutes % 60
        if hours > 0 {
            return "\(hours)h \(mins)m"
        }
        return "\(mins)m"
    }

    private func startTimer() {
        elapsedTime = session.activeDuration
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            elapsedTime = session.activeDuration
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
}
