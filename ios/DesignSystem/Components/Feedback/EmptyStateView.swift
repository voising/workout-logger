import SwiftUI

struct EmptyStateView: View {
    let icon: String
    let title: String
    let message: String
    let actionTitle: String?
    let action: (() -> Void)?

    init(
        icon: String,
        title: String,
        message: String,
        actionTitle: String? = nil,
        action: (() -> Void)? = nil
    ) {
        self.icon = icon
        self.title = title
        self.message = message
        self.actionTitle = actionTitle
        self.action = action
    }

    var body: some View {
        VStack(spacing: Spacing.lg) {
            Image(systemName: icon)
                .font(.system(size: 48, weight: .light))
                .foregroundStyle(Color.textTertiary)

            VStack(spacing: Spacing.sm) {
                Text(title)
                    .font(AppFont.title3)
                    .foregroundStyle(Color.textPrimary)

                Text(message)
                    .font(AppFont.bodyDefault)
                    .foregroundStyle(Color.textSecondary)
                    .multilineTextAlignment(.center)
            }

            if let actionTitle, let action {
                PrimaryButton(actionTitle, action: action)
                    .frame(maxWidth: 240)
            }
        }
        .padding(Spacing.xxl)
    }
}

#Preview {
    EmptyStateView(
        icon: AppIcon.mic,
        title: "No workouts yet",
        message: "Tap the mic and say what you're about to work on",
        actionTitle: "Start a Workout",
        action: {}
    )
}
