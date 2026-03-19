import SwiftUI
import WidgetKit

struct MediumWidgetView: View {
    let entry: VoxLiftWidgetEntry

    var body: some View {
        HStack(spacing: Spacing.lg) {
            // Left: stats
            VStack(alignment: .leading, spacing: Spacing.sm) {
                Image(systemName: AppIcon.dumbbell)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundStyle(Color.brandPrimary)

                Spacer()

                if !entry.activeSessionExercises.isEmpty {
                    Text("Active")
                        .font(AppFont.overline)
                        .foregroundStyle(Color.brandPrimary)
                        .textCase(.uppercase)

                    Text("\(entry.activeSessionSets) sets")
                        .font(AppFont.statMedium)
                        .foregroundStyle(Color.textPrimary)
                } else if let days = entry.daysSinceLastWorkout {
                    if days == 0 {
                        Text("Worked out today")
                            .font(AppFont.bodySmall)
                            .foregroundStyle(Color.textPrimary)
                    } else {
                        Text("\(days)d since last workout")
                            .font(AppFont.bodySmall)
                            .foregroundStyle(Color.textSecondary)
                    }
                }

                if entry.streak > 0 {
                    HStack(spacing: 4) {
                        Image(systemName: AppIcon.streak)
                            .font(.system(size: 12))
                            .foregroundStyle(Color.brandPrimary)
                        Text("\(entry.streak) day streak")
                            .font(AppFont.caption)
                            .foregroundStyle(Color.brandPrimary)
                    }
                }
            }

            // Right: exercise list
            if !entry.activeSessionExercises.isEmpty {
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    ForEach(entry.activeSessionExercises.prefix(4), id: \.self) { name in
                        Text(name)
                            .font(AppFont.bodySmall)
                            .foregroundStyle(Color.textPrimary)
                            .lineLimit(1)
                    }
                    if entry.activeSessionExercises.count > 4 {
                        Text("+\(entry.activeSessionExercises.count - 4) more")
                            .font(AppFont.caption)
                            .foregroundStyle(Color.textTertiary)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }
}
