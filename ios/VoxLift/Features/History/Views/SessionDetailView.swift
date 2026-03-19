import SwiftUI

struct SessionDetailView: View {
    let session: WorkoutSession

    @State private var expandedExerciseIDs: Set<UUID> = []

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                // Header
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    HStack {
                        if let muscleGroup = session.muscleGroup {
                            TagBadge(muscleGroup)
                        }
                        Spacer()
                        if let duration = session.duration {
                            Text(formatDuration(duration))
                                .font(AppFont.statSmall)
                                .foregroundStyle(Color.textSecondary)
                                .accessibilityLabel("Duration: \(formatDuration(duration))")
                        }
                    }

                    Text(session.date, style: .date)
                        .font(AppFont.title2)
                        .foregroundStyle(Color.textPrimary)

                    HStack(spacing: Spacing.lg) {
                        Label("\(session.exercises.count) exercises", systemImage: AppIcon.dumbbell)
                        Label("\(session.totalSets) sets", systemImage: AppIcon.checkmark)
                    }
                    .font(AppFont.bodySmall)
                    .foregroundStyle(Color.textSecondary)
                }

                Divider()

                // Exercises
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
                        isExpanded: expandedExerciseIDs.contains(exercise.id),
                        onTap: {
                            if expandedExerciseIDs.contains(exercise.id) {
                                expandedExerciseIDs.remove(exercise.id)
                            } else {
                                expandedExerciseIDs.insert(exercise.id)
                            }
                            AppHaptic.light()
                        }
                    )
                }
            }
            .padding(.horizontal, Spacing.lg)
            .padding(.top, Spacing.md)
        }
        .navigationTitle("Session")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func formatDuration(_ interval: TimeInterval) -> String {
        let minutes = Int(interval) / 60
        let hours = minutes / 60
        let mins = minutes % 60
        if hours > 0 {
            return "\(hours)h \(mins)m"
        }
        return "\(mins)m"
    }
}
