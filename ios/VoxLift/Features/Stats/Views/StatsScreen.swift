import SwiftUI
import Charts

struct StatsScreen: View {
    @Environment(SessionManager.self) private var sessionManager
    @Environment(StoreKitManager.self) private var storeKitManager
    @State private var viewModel = StatsViewModel()

    var body: some View {
        NavigationStack {
            Group {
                let sessions = sessionManager.allSessions()
                if sessions.isEmpty {
                    EmptyStateView(
                        icon: AppIcon.flame,
                        title: "No stats yet",
                        message: "Complete a workout to see your progress."
                    )
                } else if !storeKitManager.isPro {
                    proGatedView(sessions: sessions)
                } else {
                    statsContent(sessions: sessions)
                }
            }
            .navigationTitle("Stats")
        }
    }

    // MARK: - Pro Gate (show overview, blur the rest)

    private func proGatedView(sessions: [WorkoutSession]) -> some View {
        ScrollView {
            VStack(spacing: Spacing.xl) {
                overviewSection(sessions: sessions)

                // Teaser: blurred charts
                VStack(spacing: Spacing.lg) {
                    volumeChart(sessions: sessions)
                        .blur(radius: 6)
                        .allowsHitTesting(false)

                    NavigationLink {
                        PaywallView()
                    } label: {
                        HStack(spacing: Spacing.sm) {
                            Image(systemName: "lock.fill")
                            Text("Unlock All Stats")
                        }
                        .font(AppFont.bodyDefault)
                        .fontWeight(.semibold)
                        .foregroundStyle(Color.brandPrimary)
                    }
                }
                .padding(.horizontal, Spacing.lg)
            }
        }
    }

    // MARK: - Full Stats

    private func statsContent(sessions: [WorkoutSession]) -> some View {
        ScrollView {
            VStack(spacing: Spacing.xxl) {
                overviewSection(sessions: sessions)
                volumeChart(sessions: sessions)
                frequencyHeatmap(sessions: sessions)
                durationChart(sessions: sessions)
                muscleGroupChart(sessions: sessions)
                personalRecordsSection(sessions: sessions)
            }
            .padding(.bottom, Spacing.xxxl)
        }
    }

    // MARK: - Overview Cards

    private func overviewSection(sessions: [WorkoutSession]) -> some View {
        let stats = viewModel.overview(from: sessions)

        return LazyVGrid(columns: [
            GridItem(.flexible()),
            GridItem(.flexible()),
            GridItem(.flexible())
        ], spacing: Spacing.md) {
            OverviewCard(value: "\(stats.totalSessions)", label: "Workouts", icon: AppIcon.dumbbell)
            OverviewCard(value: "\(stats.totalSets)", label: "Total Sets", icon: AppIcon.checkmark)
            OverviewCard(
                value: stats.totalVolume > 0
                    ? stats.totalVolume.formatted(.number.precision(.fractionLength(0)).notation(.compactName))
                    : "—",
                label: "Volume",
                icon: AppIcon.weight
            )
            OverviewCard(value: "\(stats.currentStreak)", label: "Streak", icon: AppIcon.streak)
            OverviewCard(value: "\(stats.longestStreak)", label: "Best Streak", icon: AppIcon.flame)
            OverviewCard(value: stats.averageDuration > 0 ? "\(stats.averageDuration)m" : "—", label: "Avg Duration", icon: AppIcon.timer)
        }
        .padding(.horizontal, Spacing.lg)
    }

    // MARK: - Volume Over Time

    private func volumeChart(sessions: [WorkoutSession]) -> some View {
        let data = viewModel.weeklyVolumes(from: sessions)

        return ChartCard(title: "Weekly Volume", icon: AppIcon.weight) {
            Chart(data) { item in
                BarMark(
                    x: .value("Week", item.label),
                    y: .value("Volume", item.volume)
                )
                .foregroundStyle(Color.brandPrimary.gradient)
                .cornerRadius(CornerRadius.sm / 2)
            }
            .chartYAxis {
                AxisMarks(position: .leading) { value in
                    AxisValueLabel {
                        if let v = value.as(Double.self) {
                            Text(v.formatted(.number.notation(.compactName)))
                                .font(AppFont.caption)
                        }
                    }
                    AxisGridLine(stroke: StrokeStyle(lineWidth: 0.5, dash: [4]))
                        .foregroundStyle(Color.textTertiary)
                }
            }
            .chartXAxis {
                AxisMarks { value in
                    AxisValueLabel()
                        .font(AppFont.caption)
                }
            }
            .frame(height: 200)
        }
    }

    // MARK: - Frequency Heatmap

    private func frequencyHeatmap(sessions: [WorkoutSession]) -> some View {
        let days = viewModel.activityDays(from: sessions, days: 84) // 12 weeks

        return ChartCard(title: "Workout Days", icon: AppIcon.calendar) {
            HeatmapGrid(days: days)
                .frame(height: 100)
        }
    }

    // MARK: - Session Duration

    private func durationChart(sessions: [WorkoutSession]) -> some View {
        let data = viewModel.sessionDurations(from: sessions)

        return ChartCard(title: "Session Duration", icon: AppIcon.timer) {
            Chart(data) { item in
                LineMark(
                    x: .value("Date", item.date),
                    y: .value("Minutes", item.minutes)
                )
                .foregroundStyle(Color.brandSecondary)
                .interpolationMethod(.catmullRom)

                AreaMark(
                    x: .value("Date", item.date),
                    y: .value("Minutes", item.minutes)
                )
                .foregroundStyle(
                    LinearGradient(
                        colors: [Color.brandSecondary.opacity(0.3), Color.brandSecondary.opacity(0.0)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .interpolationMethod(.catmullRom)

                PointMark(
                    x: .value("Date", item.date),
                    y: .value("Minutes", item.minutes)
                )
                .foregroundStyle(Color.brandSecondary)
                .symbolSize(24)
            }
            .chartYAxis {
                AxisMarks(position: .leading) { value in
                    AxisValueLabel {
                        if let v = value.as(Int.self) {
                            Text("\(v)m")
                                .font(AppFont.caption)
                        }
                    }
                    AxisGridLine(stroke: StrokeStyle(lineWidth: 0.5, dash: [4]))
                        .foregroundStyle(Color.textTertiary)
                }
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .day, count: 7)) { value in
                    AxisValueLabel(format: .dateTime.month(.abbreviated).day())
                        .font(AppFont.caption)
                }
            }
            .frame(height: 180)
        }
    }

    // MARK: - Muscle Group Split

    private func muscleGroupChart(sessions: [WorkoutSession]) -> some View {
        let data = viewModel.muscleGroupSplit(from: sessions)
        let total = data.reduce(0) { $0 + $1.count }

        return ChartCard(title: "Muscle Groups", icon: AppIcon.muscleGroup) {
            HStack(spacing: Spacing.xl) {
                Chart(data) { slice in
                    SectorMark(
                        angle: .value("Count", slice.count),
                        innerRadius: .ratio(0.6),
                        angularInset: 1.5
                    )
                    .foregroundStyle(slice.color)
                    .cornerRadius(3)
                }
                .frame(width: 120, height: 120)

                VStack(alignment: .leading, spacing: Spacing.xs) {
                    ForEach(data.prefix(5)) { slice in
                        HStack(spacing: Spacing.sm) {
                            Circle()
                                .fill(slice.color)
                                .frame(width: 8, height: 8)
                            Text(slice.group)
                                .font(AppFont.bodySmall)
                                .foregroundStyle(Color.textPrimary)
                            Spacer()
                            Text("\(Int(Double(slice.count) / Double(total) * 100))%")
                                .font(AppFont.statSmall)
                                .foregroundStyle(Color.textSecondary)
                        }
                    }
                }
            }
            .frame(height: 140)
        }
    }

    // MARK: - Personal Records

    private func personalRecordsSection(sessions: [WorkoutSession]) -> some View {
        let records = viewModel.personalRecords(from: sessions)

        return VStack(alignment: .leading, spacing: Spacing.md) {
            HStack(spacing: Spacing.sm) {
                Image(systemName: AppIcon.flame)
                    .foregroundStyle(Color.brandPrimary)
                    .accessibilityHidden(true)
                Text("Personal Records")
                    .font(AppFont.title3)
                    .foregroundStyle(Color.textPrimary)
            }
            .padding(.horizontal, Spacing.lg)

            ForEach(records.prefix(10)) { record in
                AppCard {
                    HStack {
                        VStack(alignment: .leading, spacing: Spacing.xxs) {
                            Text(record.exerciseName)
                                .font(AppFont.title3)
                                .foregroundStyle(Color.textPrimary)
                            Text("\(record.totalSets) total sets")
                                .font(AppFont.caption)
                                .foregroundStyle(Color.textTertiary)
                        }

                        Spacer()

                        VStack(alignment: .trailing, spacing: Spacing.xxs) {
                            if record.maxWeight > 0 {
                                HStack(spacing: Spacing.xxs) {
                                    Text(record.maxWeight.formatted(.number.precision(.fractionLength(0...1))))
                                        .font(AppFont.statMedium)
                                        .foregroundStyle(Color.brandPrimary)
                                    Text(record.maxWeightUnit)
                                        .font(AppFont.caption)
                                        .foregroundStyle(Color.textSecondary)
                                }
                            }
                            HStack(spacing: Spacing.xxs) {
                                Text("\(record.maxReps)")
                                    .font(AppFont.statSmall)
                                    .foregroundStyle(Color.textPrimary)
                                Text("max reps")
                                    .font(AppFont.caption)
                                    .foregroundStyle(Color.textSecondary)
                            }
                        }
                    }
                }
                .padding(.horizontal, Spacing.lg)
                .accessibilityElement(children: .combine)
            }
        }
    }
}

// MARK: - Supporting Views

private struct OverviewCard: View {
    let value: String
    let label: String
    let icon: String

    var body: some View {
        VStack(spacing: Spacing.xs) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(Color.brandPrimary)
                .accessibilityHidden(true)

            Text(value)
                .font(AppFont.statMedium)
                .foregroundStyle(Color.textPrimary)
                .minimumScaleFactor(0.7)
                .lineLimit(1)

            Text(label)
                .font(AppFont.caption)
                .foregroundStyle(Color.textSecondary)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Spacing.md)
        .background(Color.backgroundSecondary, in: RoundedRectangle(cornerRadius: CornerRadius.md))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(label): \(value)")
    }
}

private struct ChartCard<Content: View>: View {
    let title: String
    let icon: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            HStack(spacing: Spacing.sm) {
                Image(systemName: icon)
                    .foregroundStyle(Color.brandPrimary)
                    .accessibilityHidden(true)
                Text(title)
                    .font(AppFont.title3)
                    .foregroundStyle(Color.textPrimary)
            }

            content
        }
        .padding(Spacing.lg)
        .background(Color.backgroundSecondary, in: RoundedRectangle(cornerRadius: CornerRadius.lg))
        .padding(.horizontal, Spacing.lg)
    }
}

// MARK: - Heatmap

private struct HeatmapGrid: View {
    let days: [StatsViewModel.DayActivity]

    private let columns = 12
    private let rows = 7

    var body: some View {
        let grid = Array(days.suffix(columns * rows))

        GeometryReader { geo in
            let cellSize = min((geo.size.width - CGFloat(columns - 1) * 3) / CGFloat(columns),
                              (geo.size.height - CGFloat(rows - 1) * 3) / CGFloat(rows))

            HStack(alignment: .top, spacing: 3) {
                ForEach(0..<columns, id: \.self) { col in
                    VStack(spacing: 3) {
                        ForEach(0..<rows, id: \.self) { row in
                            let index = col * rows + row
                            if index < grid.count {
                                let day = grid[index]
                                RoundedRectangle(cornerRadius: 2)
                                    .fill(heatColor(for: day.sessionCount))
                                    .frame(width: cellSize, height: cellSize)
                                    .accessibilityLabel(dayLabel(for: day))
                            }
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
        }
    }

    private func heatColor(for count: Int) -> Color {
        switch count {
        case 0: Color.backgroundTertiary
        case 1: Color.brandPrimary.opacity(0.3)
        case 2: Color.brandPrimary.opacity(0.6)
        default: Color.brandPrimary
        }
    }

    private func dayLabel(for day: StatsViewModel.DayActivity) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        let dateStr = formatter.string(from: day.date)
        return day.sessionCount == 0 ? "\(dateStr): no workout" : "\(dateStr): \(day.sessionCount) workout\(day.sessionCount > 1 ? "s" : "")"
    }
}
