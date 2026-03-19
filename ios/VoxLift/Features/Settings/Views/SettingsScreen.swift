import SwiftUI

struct SettingsScreen: View {
    @AppStorage("preferredWeightUnit") private var preferredWeightUnit = WeightUnit.kg.rawValue
    @Environment(SpeechService.self) private var speechService
    @Environment(StoreKitManager.self) private var storeKitManager

    var body: some View {
        NavigationStack {
            Form {
                Section("Units") {
                    Picker("Weight Unit", selection: $preferredWeightUnit) {
                        Text("Kilograms (kg)").tag(WeightUnit.kg.rawValue)
                        Text("Pounds (lbs)").tag(WeightUnit.lbs.rawValue)
                    }
                }

                Section("Microphone") {
                    HStack {
                        Text("Speech Recognition")
                        Spacer()
                        if speechService.isAuthorized {
                            Label("Enabled", systemImage: AppIcon.success)
                                .foregroundStyle(Color.success)
                                .font(AppFont.bodySmall)
                        } else {
                            Button("Enable") {
                                Task { _ = await speechService.requestAuthorization() }
                            }
                            .accessibilityHint("Requests microphone and speech recognition permission")
                        }
                    }
                    .accessibilityElement(children: .combine)

                    if !speechService.isAuthorized {
                        Text("Voice input requires microphone and speech recognition permission.")
                            .font(AppFont.caption)
                            .foregroundStyle(Color.textTertiary)
                    }
                }

                Section("Subscription") {
                    HStack {
                        Text("Status")
                        Spacer()
                        Text(storeKitManager.isPro ? "Pro" : "Free")
                            .foregroundStyle(storeKitManager.isPro ? Color.brandPrimary : Color.textSecondary)
                            .fontWeight(.medium)
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel("Subscription status: \(storeKitManager.isPro ? "Pro" : "Free")")

                    if !storeKitManager.isPro {
                        NavigationLink("Upgrade to Pro") {
                            PaywallView()
                        }
                    }

                    Button("Restore Purchases") {
                        Task { await storeKitManager.restorePurchases() }
                    }
                }

                Section("About") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0.0")
                            .foregroundStyle(Color.textSecondary)
                    }

                    Link("Privacy Policy", destination: URL(string: "https://railssquad.com/voxlift/privacy")!)

                    Link("Support", destination: URL(string: "https://railssquad.com/voxlift/support")!)
                }
            }
            .navigationTitle("Settings")
        }
    }
}
