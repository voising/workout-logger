import SwiftUI
import StoreKit

struct PaywallView: View {
    @Environment(StoreKitManager.self) private var storeKitManager
    @Environment(\.dismiss) private var dismiss
    @State private var isPurchasing = false
    @State private var showError = false
    @State private var errorMessage = ""

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.xl) {
                // Header
                VStack(spacing: Spacing.md) {
                    Image(systemName: AppIcon.flame)
                        .font(.system(size: 48, weight: .light))
                        .foregroundStyle(Color.brandPrimary)
                        .accessibilityHidden(true)

                    Text("Unlock Full History")
                        .font(AppFont.title1)
                        .foregroundStyle(Color.textPrimary)

                    Text("Track your progress over weeks and months with unlimited workout history.")
                        .font(AppFont.bodyDefault)
                        .foregroundStyle(Color.textSecondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, Spacing.xxl)

                // Plans
                VStack(spacing: Spacing.lg) {
                    if let yearly = storeKitManager.yearlyProduct {
                        PaywallCard(
                            planName: "Annual",
                            price: yearly.displayPrice,
                            period: "per year",
                            features: [
                                "Unlimited workout history",
                                "Search & filter past sessions",
                                "Export your data",
                                "Save ~40% vs monthly"
                            ],
                            isRecommended: true
                        ) {
                            purchase(yearly)
                        }
                    }

                    if let monthly = storeKitManager.monthlyProduct {
                        PaywallCard(
                            planName: "Monthly",
                            price: monthly.displayPrice,
                            period: "per month",
                            features: [
                                "Unlimited workout history",
                                "Search & filter past sessions",
                                "Export your data"
                            ],
                            isRecommended: false
                        ) {
                            purchase(monthly)
                        }
                    }

                    if storeKitManager.products.isEmpty && !storeKitManager.isLoading {
                        Text("Unable to load subscription options.")
                            .font(AppFont.bodySmall)
                            .foregroundStyle(Color.textTertiary)
                    }
                }

                // Restore
                Button("Restore Purchases") {
                    Task { await storeKitManager.restorePurchases() }
                }
                .font(AppFont.bodySmall)
                .foregroundStyle(Color.textSecondary)

                // Legal
                Text("Payment will be charged to your Apple ID account. Subscription automatically renews unless cancelled at least 24 hours before the end of the current period.")
                    .font(AppFont.caption)
                    .foregroundStyle(Color.textTertiary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, Spacing.lg)
            }
            .padding(.horizontal, Spacing.lg)
        }
        .background(Color.backgroundPrimary)
        .navigationTitle("Pro")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Purchase Error", isPresented: $showError) {
            Button("OK") {}
        } message: {
            Text(errorMessage)
        }
        .onChange(of: storeKitManager.isPro) { _, isPro in
            if isPro { dismiss() }
        }
    }

    private func purchase(_ product: Product) {
        guard !isPurchasing else { return }
        isPurchasing = true
        Task {
            do {
                _ = try await storeKitManager.purchase(product)
            } catch {
                errorMessage = error.localizedDescription
                showError = true
            }
            isPurchasing = false
        }
    }
}
