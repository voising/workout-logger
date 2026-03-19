import SwiftUI

enum AppFont {
    // MARK: - Headings (SF Pro Rounded — friendly, physical feel)
    static let largeTitle = Font.system(.largeTitle, design: .rounded, weight: .bold)
    static let title1 = Font.system(.title, design: .rounded, weight: .semibold)
    static let title2 = Font.system(.title2, design: .rounded, weight: .semibold)
    static let title3 = Font.system(.title3, design: .rounded, weight: .medium)

    // MARK: - Body (SF Pro — clean readability)
    static let bodyLarge = Font.system(.body, design: .default, weight: .regular)
    static let bodyDefault = Font.system(.subheadline, design: .default, weight: .regular)
    static let bodySmall = Font.system(.footnote, design: .default, weight: .regular)

    // MARK: - Labels
    static let caption = Font.system(.caption, design: .default, weight: .medium)
    static let overline = Font.system(.caption2, design: .default, weight: .semibold)

    // MARK: - Numeric (for reps, weights — monospaced for alignment)
    static let statLarge = Font.system(.largeTitle, design: .rounded, weight: .bold).monospacedDigit()
    static let statMedium = Font.system(.title2, design: .rounded, weight: .semibold).monospacedDigit()
    static let statSmall = Font.system(.body, design: .rounded, weight: .medium).monospacedDigit()
}
