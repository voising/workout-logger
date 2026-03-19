import SwiftUI

enum ToastStyle {
    case success
    case error
    case warning
    case info

    var icon: String {
        switch self {
        case .success: AppIcon.success
        case .error: AppIcon.error
        case .warning: AppIcon.warning
        case .info: AppIcon.info
        }
    }

    var tint: Color {
        switch self {
        case .success: .success
        case .error: .error
        case .warning: .warning
        case .info: .info
        }
    }
}

struct ToastView: View {
    let message: String
    let style: ToastStyle
    let onDismiss: (() -> Void)?

    init(_ message: String, style: ToastStyle = .info, onDismiss: (() -> Void)? = nil) {
        self.message = message
        self.style = style
        self.onDismiss = onDismiss
    }

    var body: some View {
        HStack(spacing: Spacing.sm) {
            Image(systemName: style.icon)
                .foregroundStyle(style.tint)

            Text(message)
                .font(AppFont.bodyDefault)
                .foregroundStyle(Color.textPrimary)

            Spacer()

            if let onDismiss {
                Button(action: onDismiss) {
                    Image(systemName: AppIcon.close)
                        .font(AppFont.caption)
                        .foregroundStyle(Color.textTertiary)
                }
            }
        }
        .padding(.horizontal, Spacing.lg)
        .padding(.vertical, Spacing.md)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: CornerRadius.md))
        .appShadow(.medium)
        .padding(.horizontal, Spacing.lg)
    }
}

// MARK: - Toast Modifier

struct ToastModifier: ViewModifier {
    @Binding var isPresented: Bool
    let message: String
    let style: ToastStyle
    let duration: TimeInterval

    func body(content: Content) -> some View {
        content.overlay(alignment: .top) {
            if isPresented {
                ToastView(message, style: style)
                    .transition(.slideUp)
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
                            withAnimation(AppAnimation.standard) {
                                isPresented = false
                            }
                        }
                    }
                    .padding(.top, Spacing.xl)
            }
        }
        .animation(AppAnimation.spring, value: isPresented)
    }
}

extension View {
    func toast(isPresented: Binding<Bool>, message: String, style: ToastStyle = .info, duration: TimeInterval = 3) -> some View {
        modifier(ToastModifier(isPresented: isPresented, message: message, style: style, duration: duration))
    }
}

#Preview {
    VStack(spacing: Spacing.lg) {
        ToastView("Set logged: 50 reps", style: .success)
        ToastView("Could not recognize exercise", style: .error)
        ToastView("Session ended automatically", style: .warning)
        ToastView("Tip: say the exercise name first", style: .info)
    }
}
