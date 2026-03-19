import SwiftUI

/// Debug-only component gallery. Accessible via Window menu → "Design System Gallery" in DEBUG builds.
struct ComponentGallery: View {
    @State private var selectedSection: GallerySection = .tokens

    enum GallerySection: String, CaseIterable {
        case tokens = "Tokens"
        case buttons = "Buttons"
        case cards = "Cards"
        case feedback = "Feedback"
        case input = "Input"
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.xxl) {
                    Picker("Section", selection: $selectedSection) {
                        ForEach(GallerySection.allCases, id: \.self) { section in
                            Text(section.rawValue).tag(section)
                        }
                    }
                    .pickerStyle(.segmented)

                    switch selectedSection {
                    case .tokens:
                        tokensSection
                    case .buttons:
                        buttonsSection
                    case .cards:
                        cardsSection
                    case .feedback:
                        feedbackSection
                    case .input:
                        inputSection
                    }
                }
                .padding(Spacing.xl)
            }
            .navigationTitle("Design System")
        }
    }

    // MARK: - Tokens

    @ViewBuilder
    private var tokensSection: some View {
        // Colors
        SectionHeader("Colors — Brand")
        HStack(spacing: Spacing.sm) {
            ColorSwatch("Primary", color: .brandPrimary)
            ColorSwatch("Secondary", color: .brandSecondary)
            ColorSwatch("Tertiary", color: .brandTertiary)
        }

        SectionHeader("Colors — Background")
        HStack(spacing: Spacing.sm) {
            ColorSwatch("Primary", color: .backgroundPrimary)
            ColorSwatch("Secondary", color: .backgroundSecondary)
            ColorSwatch("Tertiary", color: .backgroundTertiary)
        }

        SectionHeader("Colors — Semantic")
        HStack(spacing: Spacing.sm) {
            ColorSwatch("Success", color: .success)
            ColorSwatch("Warning", color: .warning)
            ColorSwatch("Error", color: .error)
            ColorSwatch("Info", color: .info)
        }

        // Typography
        SectionHeader("Typography")
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text("Large Title").font(AppFont.largeTitle)
            Text("Title 1").font(AppFont.title1)
            Text("Title 2").font(AppFont.title2)
            Text("Title 3").font(AppFont.title3)
            Text("Body Large").font(AppFont.bodyLarge)
            Text("Body Default").font(AppFont.bodyDefault)
            Text("Body Small").font(AppFont.bodySmall)
            Text("Caption").font(AppFont.caption)
            Text("OVERLINE").font(AppFont.overline)
            Text("123,456").font(AppFont.statLarge)
        }

        // Spacing
        SectionHeader("Spacing")
        VStack(alignment: .leading, spacing: Spacing.sm) {
            SpacingSwatch("xxs", value: Spacing.xxs)
            SpacingSwatch("xs", value: Spacing.xs)
            SpacingSwatch("sm", value: Spacing.sm)
            SpacingSwatch("md", value: Spacing.md)
            SpacingSwatch("lg", value: Spacing.lg)
            SpacingSwatch("xl", value: Spacing.xl)
            SpacingSwatch("xxl", value: Spacing.xxl)
            SpacingSwatch("xxxl", value: Spacing.xxxl)
        }
    }

    // MARK: - Buttons

    @ViewBuilder
    private var buttonsSection: some View {
        SectionHeader("Primary")
        PrimaryButton("Start Workout", icon: AppIcon.mic) {}
        PrimaryButton("Loading...", isLoading: true) {}

        SectionHeader("Secondary")
        SecondaryButton("End Session", icon: AppIcon.checkmark) {}

        SectionHeader("Destructive")
        DestructiveButton("Delete Session", icon: AppIcon.delete) {}

        SectionHeader("Text")
        TextButton("Undo", icon: AppIcon.undo) {}

        SectionHeader("Mic Button")
        HStack(spacing: Spacing.xxl) {
            VStack {
                MicButton(state: .idle) {}
                Text("Idle").font(AppFont.caption)
            }
            VStack {
                MicButton(state: .listening) {}
                Text("Listening").font(AppFont.caption)
            }
            VStack {
                MicButton(state: .processing) {}
                Text("Processing").font(AppFont.caption)
            }
        }
    }

    // MARK: - Cards

    @ViewBuilder
    private var cardsSection: some View {
        SectionHeader("Exercise Card (Expanded)")
        ExerciseCard(
            name: "Bench Press",
            totalReps: 36,
            totalVolume: 2880,
            sets: [
                SetChipData(id: UUID(), setNumber: 1, reps: 12, weight: 80, unit: "kg"),
                SetChipData(id: UUID(), setNumber: 2, reps: 12, weight: 80, unit: "kg"),
                SetChipData(id: UUID(), setNumber: 3, reps: 12, weight: 80, unit: "kg"),
            ],
            isExpanded: true,
            onTap: {}
        )

        SectionHeader("Exercise Card (Bodyweight)")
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

        SectionHeader("Session Summary Card")
        SessionSummaryCard(
            date: .now,
            muscleGroup: "upper body",
            exerciseCount: 4,
            totalSets: 12,
            duration: 3420,
            onTap: {}
        )

        SectionHeader("Tags")
        HStack(spacing: Spacing.sm) {
            TagBadge("upper body")
            TagBadge("legs")
            TagBadge("back")
            TagBadge("core")
        }

        SectionHeader("Skeleton")
        SkeletonCard()
    }

    // MARK: - Feedback

    @ViewBuilder
    private var feedbackSection: some View {
        SectionHeader("Toasts")
        ToastView("Set logged: 12×80kg", style: .success)
        ToastView("Could not recognize exercise", style: .error)
        ToastView("Session ended automatically", style: .warning)
        ToastView("Tip: say the exercise name first", style: .info)

        SectionHeader("Empty State")
        EmptyStateView(
            icon: AppIcon.mic,
            title: "No workouts yet",
            message: "Tap the mic and say what you're about to work on",
            actionTitle: "Start a Workout",
            action: {}
        )
    }

    // MARK: - Input

    @ViewBuilder
    private var inputSection: some View {
        SectionHeader("Voice Input Overlay")
        Text("(Full-screen — see VoiceInputOverlay preview)")
            .font(AppFont.bodyDefault)
            .foregroundStyle(Color.textSecondary)

        SectionHeader("Paywall")
        PaywallCard(
            planName: "Yearly",
            price: "$29.99",
            period: "year",
            features: ["Full history", "Progress charts", "Data export", "Save 37%"],
            isRecommended: true,
            action: {}
        )
    }
}

// MARK: - Gallery Helpers

private struct SectionHeader: View {
    let title: String
    init(_ title: String) { self.title = title }

    var body: some View {
        Text(title)
            .font(AppFont.overline)
            .foregroundStyle(Color.textTertiary)
            .textCase(.uppercase)
    }
}

private struct ColorSwatch: View {
    let name: String
    let color: Color

    init(_ name: String, color: Color) {
        self.name = name
        self.color = color
    }

    var body: some View {
        VStack(spacing: Spacing.xs) {
            RoundedRectangle(cornerRadius: CornerRadius.sm)
                .fill(color)
                .frame(width: 60, height: 60)
                .overlay(
                    RoundedRectangle(cornerRadius: CornerRadius.sm)
                        .stroke(Color.textTertiary.opacity(0.2), lineWidth: 1)
                )
            Text(name)
                .font(AppFont.caption)
                .foregroundStyle(Color.textSecondary)
        }
    }
}

private struct SpacingSwatch: View {
    let name: String
    let value: CGFloat

    init(_ name: String, value: CGFloat) {
        self.name = name
        self.value = value
    }

    var body: some View {
        HStack(spacing: Spacing.md) {
            Text(name)
                .font(AppFont.caption)
                .frame(width: 40, alignment: .trailing)
            RoundedRectangle(cornerRadius: 2)
                .fill(Color.brandPrimary)
                .frame(width: value * 4, height: 12)
            Text("\(Int(value))pt")
                .font(AppFont.caption)
                .foregroundStyle(Color.textSecondary)
        }
    }
}

#Preview {
    ComponentGallery()
}
