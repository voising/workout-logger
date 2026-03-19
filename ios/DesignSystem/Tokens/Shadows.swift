import SwiftUI

struct AppShadow {
    let color: Color
    let radius: CGFloat
    let x: CGFloat
    let y: CGFloat

    static let small = AppShadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 2)
    static let medium = AppShadow(color: .black.opacity(0.12), radius: 8, x: 0, y: 4)
    static let large = AppShadow(color: .black.opacity(0.16), radius: 16, x: 0, y: 8)

    // Mic button glow — uses brand color
    static let glow = AppShadow(color: .brandPrimary.opacity(0.3), radius: 12, x: 0, y: 4)
}

extension View {
    func appShadow(_ shadow: AppShadow) -> some View {
        self.shadow(color: shadow.color, radius: shadow.radius, x: shadow.x, y: shadow.y)
    }
}
