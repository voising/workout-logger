import SwiftUI

extension AnyTransition {
    static var slideUp: AnyTransition { .move(edge: .bottom).combined(with: .opacity) }
    static var fadeScale: AnyTransition { .opacity.combined(with: .scale(scale: 0.9)) }
    static var slideTrailing: AnyTransition { .move(edge: .trailing).combined(with: .opacity) }

    // Set chip appearing after voice log
    static var chipAppear: AnyTransition { .scale(scale: 0.5).combined(with: .opacity) }
}
