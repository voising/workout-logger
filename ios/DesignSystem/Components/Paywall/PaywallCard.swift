import SwiftUI

struct PaywallCard: View {
    let planName: String
    let price: String
    let period: String
    let features: [String]
    let isRecommended: Bool
    let action: () -> Void

    var body: some View {
        VStack(spacing: Spacing.lg) {
            // Header
            VStack(spacing: Spacing.xs) {
                if isRecommended {
                    Text("BEST VALUE")
                        .font(AppFont.overline)
                        .foregroundStyle(Color.brandPrimary)
                }

                Text(planName)
                    .font(AppFont.title2)
                    .foregroundStyle(Color.textPrimary)

                HStack(alignment: .firstTextBaseline, spacing: Spacing.xxs) {
                    Text(price)
                        .font(AppFont.statLarge)
                        .foregroundStyle(Color.textPrimary)
                    Text("/ \(period)")
                        .font(AppFont.bodyDefault)
                        .foregroundStyle(Color.textSecondary)
                }
            }

            // Features
            VStack(alignment: .leading, spacing: Spacing.sm) {
                ForEach(features, id: \.self) { feature in
                    HStack(spacing: Spacing.sm) {
                        Image(systemName: AppIcon.checkmark)
                            .font(AppFont.caption)
                            .foregroundStyle(Color.success)
                            .accessibilityHidden(true)
                        Text(feature)
                            .font(AppFont.bodyDefault)
                            .foregroundStyle(Color.textSecondary)
                    }
                }
            }

            PrimaryButton("Subscribe", action: action)
        }
        .padding(Spacing.xl)
        .background(Color.backgroundSecondary)
        .clipShape(RoundedRectangle(cornerRadius: CornerRadius.lg))
        .overlay(
            RoundedRectangle(cornerRadius: CornerRadius.lg)
                .stroke(isRecommended ? Color.brandPrimary : Color.clear, lineWidth: 2)
        )
        .appShadow(isRecommended ? .medium : .small)
        .accessibilityElement(children: .contain)
        .accessibilityLabel("\(planName) plan, \(price) \(period)" + (isRecommended ? ", best value" : ""))
    }
}

#Preview {
    VStack(spacing: Spacing.lg) {
        PaywallCard(
            planName: "Monthly",
            price: "$3.99",
            period: "month",
            features: ["Full history", "Progress charts", "Data export"],
            isRecommended: false,
            action: {}
        )
        PaywallCard(
            planName: "Yearly",
            price: "$29.99",
            period: "year",
            features: ["Full history", "Progress charts", "Data export", "Save 37%"],
            isRecommended: true,
            action: {}
        )
    }
    .padding()
}
