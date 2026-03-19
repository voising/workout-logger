import SwiftUI

extension Color {
    // MARK: - Brand
    // Placeholder values — final hex defined in Step 08 (Branding).
    // Token names are stable. Only the Asset Catalog values change.
    static let brandPrimary = Color("BrandPrimary")         // Main action — mic button, CTAs
    static let brandSecondary = Color("BrandSecondary")     // Supporting accent
    static let brandTertiary = Color("BrandTertiary")       // Subtle accent

    // MARK: - Backgrounds
    static let backgroundPrimary = Color("BackgroundPrimary")       // Canvas (Layer 0)
    static let backgroundSecondary = Color("BackgroundSecondary")   // Surface / cards (Layer 1)
    static let backgroundTertiary = Color("BackgroundTertiary")     // Nested containers

    // MARK: - Text
    static let textPrimary = Color("TextPrimary")           // Headlines, body
    static let textSecondary = Color("TextSecondary")       // 60-70% — captions, metadata
    static let textTertiary = Color("TextTertiary")         // 35-40% — disabled, hints

    // MARK: - Semantic / Feedback
    static let success = Color("Success")       // Set logged, session complete
    static let warning = Color("Warning")       // Ambiguous match, auto-end notice
    static let error = Color("Error")           // Delete, failed recognition
    static let info = Color("Info")             // Tips, onboarding highlights
}
