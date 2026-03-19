import SwiftUI

struct SecondaryButton: View {
    let title: String
    let icon: String?
    let action: () -> Void

    init(_ title: String, icon: String? = nil, action: @escaping () -> Void) {
        self.title = title
        self.icon = icon
        self.action = action
    }

    var body: some View {
        Button(action: {
            AppHaptic.light()
            action()
        }) {
            HStack(spacing: Spacing.sm) {
                if let icon {
                    Image(systemName: icon)
                }
                Text(title)
                    .font(AppFont.bodyLarge)
                    .fontWeight(.medium)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 44)
            .background(Color.backgroundSecondary)
            .foregroundStyle(Color.textPrimary)
            .clipShape(RoundedRectangle(cornerRadius: CornerRadius.md))
            .overlay(
                RoundedRectangle(cornerRadius: CornerRadius.md)
                    .stroke(Color.textTertiary.opacity(0.3), lineWidth: 1)
            )
        }
        .pressEffect()
    }
}

#Preview {
    VStack(spacing: Spacing.lg) {
        SecondaryButton("End Session", icon: AppIcon.checkmark) {}
        SecondaryButton("Cancel") {}
    }
    .padding()
}
