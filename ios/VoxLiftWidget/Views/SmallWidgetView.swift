import SwiftUI
import WidgetKit

struct SmallWidgetView: View {
    let entry: VoxLiftWidgetEntry

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Image(systemName: AppIcon.dumbbell)
                .font(.system(size: 20, weight: .medium))
                .foregroundStyle(Color.brandPrimary)

            Spacer()

            if let days = entry.daysSinceLastWorkout {
                if days == 0 {
                    Text("Today")
                        .font(AppFont.statLarge)
                        .foregroundStyle(Color.textPrimary)
                        .minimumScaleFactor(0.7)
                } else {
                    HStack(alignment: .firstTextBaseline, spacing: 2) {
                        Text("\(days)")
                            .font(AppFont.statLarge)
                            .foregroundStyle(Color.textPrimary)
                        Text(days == 1 ? "day" : "days")
                            .font(AppFont.caption)
                            .foregroundStyle(Color.textSecondary)
                    }
                }

                Text("since last workout")
                    .font(AppFont.caption)
                    .foregroundStyle(Color.textSecondary)
                    .lineLimit(1)
            } else {
                Text("No workouts yet")
                    .font(AppFont.bodySmall)
                    .foregroundStyle(Color.textSecondary)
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
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
