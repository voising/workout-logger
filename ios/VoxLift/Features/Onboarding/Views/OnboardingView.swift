import SwiftUI

struct OnboardingView: View {
    let onComplete: () -> Void

    @State private var currentPage = 0
    @Environment(SpeechService.self) private var speechService

    var body: some View {
        TabView(selection: $currentPage) {
            // Page 1: Voice-first concept
            VStack(spacing: Spacing.xl) {
                Spacer()

                Image(systemName: AppIcon.mic)
                    .font(.system(size: 72, weight: .light))
                    .foregroundStyle(Color.brandPrimary)
                    .accessibilityHidden(true)

                VStack(spacing: Spacing.md) {
                    Text("Log Workouts\nWith Your Voice")
                        .font(AppFont.largeTitle)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color.textPrimary)

                    Text("No tapping. No typing.\nJust speak between sets.")
                        .font(AppFont.bodyLarge)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color.textSecondary)
                }

                Spacer()

                PrimaryButton("Next") {
                    withAnimation(AppAnimation.standard) {
                        currentPage = 1
                    }
                }
            }
            .padding(.horizontal, Spacing.xl)
            .padding(.bottom, Spacing.xxxl)
            .tag(0)

            // Page 2: How it works
            VStack(spacing: Spacing.xl) {
                Spacer()

                VStack(spacing: Spacing.xxl) {
                    OnboardingStep(
                        icon: AppIcon.mic,
                        title: "Speak",
                        description: "\"50 reps of pushups\""
                    )
                    OnboardingStep(
                        icon: AppIcon.checkmark,
                        title: "See",
                        description: "Set logged instantly"
                    )
                    OnboardingStep(
                        icon: AppIcon.flame,
                        title: "Done",
                        description: "Track your progress over time"
                    )
                }

                Spacer()

                PrimaryButton("Next") {
                    withAnimation(AppAnimation.standard) {
                        currentPage = 2
                    }
                }
            }
            .padding(.horizontal, Spacing.xl)
            .padding(.bottom, Spacing.xxxl)
            .tag(1)

            // Page 3: Microphone permission
            VStack(spacing: Spacing.xl) {
                Spacer()

                Image(systemName: AppIcon.waveform)
                    .font(.system(size: 72, weight: .light))
                    .foregroundStyle(Color.brandPrimary)
                    .accessibilityHidden(true)

                VStack(spacing: Spacing.md) {
                    Text("Enable Microphone")
                        .font(AppFont.title1)
                        .foregroundStyle(Color.textPrimary)

                    Text("VoxLift processes your voice entirely on-device. Nothing is sent to the cloud.")
                        .font(AppFont.bodyDefault)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color.textSecondary)
                }

                Spacer()

                VStack(spacing: Spacing.md) {
                    PrimaryButton("Allow Microphone Access") {
                        Task { @MainActor in
                            _ = await speechService.requestAuthorization()
                            onComplete()
                        }
                    }

                    TextButton("Skip for now") {
                        onComplete()
                    }
                }
            }
            .padding(.horizontal, Spacing.xl)
            .padding(.bottom, Spacing.xxxl)
            .tag(2)
        }
        .tabViewStyle(.page(indexDisplayMode: .always))
        .background(Color.backgroundPrimary)
    }
}

private struct OnboardingStep: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(spacing: Spacing.lg) {
            Image(systemName: icon)
                .font(.system(size: 28, weight: .medium))
                .foregroundStyle(Color.brandPrimary)
                .frame(width: 48, height: 48)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: Spacing.xxs) {
                Text(title)
                    .font(AppFont.title3)
                    .foregroundStyle(Color.textPrimary)

                Text(description)
                    .font(AppFont.bodyDefault)
                    .foregroundStyle(Color.textSecondary)
            }

            Spacer()
        }
        .accessibilityElement(children: .combine)
    }
}
