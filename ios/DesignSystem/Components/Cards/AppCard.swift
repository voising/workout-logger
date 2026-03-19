import SwiftUI

// MARK: - Base Card

struct AppCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding(Spacing.lg)
            .background(Color.backgroundSecondary)
            .clipShape(RoundedRectangle(cornerRadius: CornerRadius.lg))
            .appShadow(.small)
    }
}

// MARK: - Exercise Card

struct ExerciseCard: View {
    let name: String
    let totalReps: Int
    let totalVolume: Double?
    let sets: [SetChipData]
    let isExpanded: Bool
    let onTap: () -> Void

    var body: some View {
        AppCard {
            VStack(alignment: .leading, spacing: Spacing.md) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: Spacing.xs) {
                        Text(name)
                            .font(AppFont.title3)
                            .foregroundStyle(Color.textPrimary)

                        HStack(spacing: Spacing.md) {
                            Label("\(totalReps) reps", systemImage: AppIcon.rep)
                            if let volume = totalVolume, volume > 0 {
                                Label(String(format: "%.0f kg", volume), systemImage: AppIcon.weight)
                            }
                        }
                        .font(AppFont.caption)
                        .foregroundStyle(Color.textSecondary)
                    }

                    Spacer()

                    Image(systemName: isExpanded ? AppIcon.chevronDown : AppIcon.chevronRight)
                        .font(AppFont.bodyDefault)
                        .foregroundStyle(Color.textTertiary)
                        .rotationEffect(.degrees(isExpanded ? 0 : 0))
                        .accessibilityHidden(true)
                }

                // Set chips (when expanded or always if few)
                if isExpanded || sets.count <= 3 {
                    FlowLayout(spacing: Spacing.sm) {
                        ForEach(sets) { set in
                            SetChip(data: set)
                                .transition(.chipAppear)
                        }
                    }
                }
            }
        }
        .onTapGesture {
            AppHaptic.light()
            onTap()
        }
        .pressEffect()
        .accessibilityElement(children: .combine)
        .accessibilityLabel(exerciseAccessibilityLabel)
        .accessibilityHint(isExpanded ? "Double tap to collapse sets" : "Double tap to expand sets")
        .accessibilityAddTraits(.isButton)
    }

    private var exerciseAccessibilityLabel: String {
        var parts = [name, "\(totalReps) reps"]
        if let volume = totalVolume, volume > 0 {
            parts.append(String(format: "%.0f kg total volume", volume))
        }
        parts.append("\(sets.count) sets")
        return parts.joined(separator: ", ")
    }
}

// MARK: - Set Chip

struct SetChipData: Identifiable {
    let id: UUID
    let setNumber: Int
    let reps: Int
    let weight: Double?
    let unit: String // "kg" or "lbs"
}

struct SetChip: View {
    let data: SetChipData

    var body: some View {
        Text(label)
            .font(AppFont.caption)
            .fontWeight(.medium)
            .foregroundStyle(Color.textPrimary)
            .padding(.horizontal, Spacing.sm)
            .padding(.vertical, Spacing.xs)
            .background(Color.backgroundTertiary)
            .clipShape(RoundedRectangle(cornerRadius: CornerRadius.sm))
    }

    private var label: String {
        if let weight = data.weight, weight > 0 {
            return "\(data.reps)×\(String(format: "%.0f", weight))\(data.unit)"
        }
        return "\(data.reps) reps"
    }
}

// MARK: - Session Summary Card (for history)

struct SessionSummaryCard: View {
    let date: Date
    let muscleGroup: String?
    let exerciseCount: Int
    let totalSets: Int
    let duration: TimeInterval?
    let onTap: () -> Void

    var body: some View {
        AppCard {
            HStack {
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text(date, style: .date)
                        .font(AppFont.bodyLarge)
                        .fontWeight(.semibold)
                        .foregroundStyle(Color.textPrimary)

                    HStack(spacing: Spacing.md) {
                        if let muscleGroup {
                            TagBadge(muscleGroup)
                        }
                        Text("\(exerciseCount) exercises · \(totalSets) sets")
                            .font(AppFont.caption)
                            .foregroundStyle(Color.textSecondary)
                    }
                }

                Spacer()

                if let duration {
                    Text(formatDuration(duration))
                        .font(AppFont.statSmall)
                        .foregroundStyle(Color.textTertiary)
                }

                Image(systemName: AppIcon.chevronRight)
                    .font(AppFont.caption)
                    .foregroundStyle(Color.textTertiary)
                    .accessibilityHidden(true)
            }
        }
        .onTapGesture {
            AppHaptic.light()
            onTap()
        }
        .pressEffect()
        .accessibilityElement(children: .combine)
        .accessibilityLabel(sessionAccessibilityLabel)
        .accessibilityHint("Double tap to view session details")
        .accessibilityAddTraits(.isButton)
    }

    private var sessionAccessibilityLabel: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        var parts = [formatter.string(from: date)]
        if let muscleGroup {
            parts.append(muscleGroup)
        }
        parts.append("\(exerciseCount) exercises, \(totalSets) sets")
        if let duration {
            parts.append(formatDuration(duration))
        }
        return parts.joined(separator: ", ")
    }

    private func formatDuration(_ interval: TimeInterval) -> String {
        let minutes = Int(interval) / 60
        if minutes < 60 {
            return "\(minutes)m"
        }
        return "\(minutes / 60)h \(minutes % 60)m"
    }
}

// MARK: - Tag Badge

struct TagBadge: View {
    let text: String

    init(_ text: String) {
        self.text = text
    }

    var body: some View {
        Text(text.lowercased())
            .font(AppFont.overline)
            .foregroundStyle(Color.brandPrimary)
            .padding(.horizontal, Spacing.sm)
            .padding(.vertical, Spacing.xxs)
            .background(Color.brandPrimary.opacity(0.12))
            .clipShape(RoundedRectangle(cornerRadius: CornerRadius.sm))
    }
}

#Preview {
    ScrollView {
        VStack(spacing: Spacing.lg) {
            ExerciseCard(
                name: "Pushups",
                totalReps: 100,
                totalVolume: nil,
                sets: [
                    SetChipData(id: UUID(), setNumber: 1, reps: 50, weight: nil, unit: "kg"),
                    SetChipData(id: UUID(), setNumber: 2, reps: 50, weight: nil, unit: "kg"),
                ],
                isExpanded: true,
                onTap: {}
            )

            ExerciseCard(
                name: "Bench Press",
                totalReps: 36,
                totalVolume: 2880,
                sets: [
                    SetChipData(id: UUID(), setNumber: 1, reps: 12, weight: 80, unit: "kg"),
                    SetChipData(id: UUID(), setNumber: 2, reps: 12, weight: 80, unit: "kg"),
                    SetChipData(id: UUID(), setNumber: 3, reps: 12, weight: 80, unit: "kg"),
                ],
                isExpanded: false,
                onTap: {}
            )

            SessionSummaryCard(
                date: .now,
                muscleGroup: "upper body",
                exerciseCount: 4,
                totalSets: 12,
                duration: 3420,
                onTap: {}
            )

            TagBadge("legs")
        }
        .padding()
    }
}
