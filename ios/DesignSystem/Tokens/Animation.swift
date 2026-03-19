import SwiftUI

enum AppAnimation {
    static let quick = Animation.easeInOut(duration: 0.15)
    static let standard = Animation.easeInOut(duration: 0.25)
    static let slow = Animation.easeInOut(duration: 0.4)

    // Spring — default for all interactive elements
    static let spring = Animation.spring(response: 0.4, dampingFraction: 0.85)
    static let bouncy = Animation.spring(response: 0.4, dampingFraction: 0.6)
    static let snappy = Animation.spring(response: 0.3, dampingFraction: 0.7)

    // Voice-specific
    static let pulse = Animation.easeInOut(duration: 0.8).repeatForever(autoreverses: true)
    static let waveform = Animation.spring(response: 0.2, dampingFraction: 0.5)
}
