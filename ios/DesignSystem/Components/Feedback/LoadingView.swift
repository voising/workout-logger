import SwiftUI

// MARK: - Shimmer Modifier

struct ShimmerModifier: ViewModifier {
    @State private var phase: CGFloat = 0

    func body(content: Content) -> some View {
        content
            .overlay(
                LinearGradient(
                    colors: [.clear, .white.opacity(0.3), .clear],
                    startPoint: .leading,
                    endPoint: .trailing
                )
                .offset(x: phase)
                .mask(content)
            )
            .onAppear {
                withAnimation(.linear(duration: 1.5).repeatForever(autoreverses: false)) {
                    phase = 300
                }
            }
    }
}

extension View {
    func shimmer() -> some View {
        modifier(ShimmerModifier())
    }
}

// MARK: - Skeleton Card

struct SkeletonCard: View {
    var body: some View {
        AppCard {
            VStack(alignment: .leading, spacing: Spacing.md) {
                RoundedRectangle(cornerRadius: CornerRadius.sm)
                    .fill(Color.backgroundTertiary)
                    .frame(width: 140, height: 20)

                RoundedRectangle(cornerRadius: CornerRadius.sm)
                    .fill(Color.backgroundTertiary)
                    .frame(height: 14)

                HStack(spacing: Spacing.sm) {
                    ForEach(0..<3, id: \.self) { _ in
                        RoundedRectangle(cornerRadius: CornerRadius.sm)
                            .fill(Color.backgroundTertiary)
                            .frame(width: 60, height: 28)
                    }
                }
            }
        }
        .shimmer()
    }
}

#Preview {
    VStack(spacing: Spacing.lg) {
        SkeletonCard()
        SkeletonCard()
    }
    .padding()
}
