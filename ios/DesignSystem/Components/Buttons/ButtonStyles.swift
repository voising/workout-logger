import SwiftUI

// MARK: - Press Effect Modifier

struct PressEffect: ViewModifier {
    @State private var isPressed = false

    func body(content: Content) -> some View {
        content
            .scaleEffect(isPressed ? 0.96 : 1.0)
            .animation(.spring(response: 0.2, dampingFraction: 0.7), value: isPressed)
            .simultaneousGesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { _ in isPressed = true }
                    .onEnded { _ in isPressed = false }
            )
    }
}

extension View {
    func pressEffect() -> some View {
        modifier(PressEffect())
    }
}

// MARK: - Destructive Button

struct DestructiveButton: View {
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
            AppHaptic.error()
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
            .foregroundStyle(Color.error)
        }
        .pressEffect()
    }
}

// MARK: - Text Button (Tertiary)

struct TextButton: View {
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
            HStack(spacing: Spacing.xs) {
                if let icon {
                    Image(systemName: icon)
                }
                Text(title)
                    .font(AppFont.bodyDefault)
                    .fontWeight(.medium)
            }
            .foregroundStyle(Color.brandPrimary)
        }
        .pressEffect()
    }
}

#Preview {
    VStack(spacing: Spacing.lg) {
        DestructiveButton("Delete Session", icon: AppIcon.delete) {}
        TextButton("Undo", icon: AppIcon.undo) {}
    }
    .padding()
}
