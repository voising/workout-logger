import SwiftUI

/// The hero element — floating mic button for voice input.
/// Three states: idle, listening, processing.
enum MicButtonState {
    case idle
    case listening
    case processing
}

struct MicButton: View {
    let state: MicButtonState
    let action: () -> Void

    @State private var pulseScale: CGFloat = 1.0
    @State private var glowOpacity: Double = 0.0

    private var size: CGFloat { 72 }

    var body: some View {
        Button(action: {
            switch state {
            case .idle:
                AppHaptic.medium()
            case .listening:
                AppHaptic.light()
            case .processing:
                break
            }
            action()
        }) {
            ZStack {
                // Pulsing glow ring (listening state)
                if state == .listening {
                    Circle()
                        .fill(Color.brandPrimary.opacity(0.15))
                        .frame(width: size + 24, height: size + 24)
                        .scaleEffect(pulseScale)
                        .opacity(glowOpacity)
                }

                // Main circle
                Circle()
                    .fill(backgroundColor)
                    .frame(width: size, height: size)
                    .appShadow(state == .listening ? .glow : .medium)

                // Icon
                Group {
                    switch state {
                    case .idle:
                        Image(systemName: AppIcon.mic)
                            .font(.system(size: 28, weight: .semibold))
                    case .listening:
                        Image(systemName: AppIcon.waveform)
                            .font(.system(size: 28, weight: .semibold))
                            .symbolEffect(.variableColor.iterative, options: .repeating)
                    case .processing:
                        ProgressView()
                            .tint(.white)
                            .scaleEffect(1.2)
                    }
                }
                .foregroundStyle(.white)
            }
        }
        .disabled(state == .processing)
        .pressEffect()
        .onChange(of: state) { _, newState in
            withAnimation(newState == .listening ? AppAnimation.pulse : .default) {
                pulseScale = newState == .listening ? 1.15 : 1.0
                glowOpacity = newState == .listening ? 1.0 : 0.0
            }
        }
        .accessibilityLabel(accessibilityLabel)
    }

    private var backgroundColor: Color {
        switch state {
        case .idle: Color.brandPrimary
        case .listening: Color.error
        case .processing: Color.brandPrimary.opacity(0.6)
        }
    }

    private var accessibilityLabel: String {
        switch state {
        case .idle: "Start voice input"
        case .listening: "Stop listening"
        case .processing: "Processing voice input"
        }
    }
}

#Preview {
    VStack(spacing: Spacing.xxl) {
        MicButton(state: .idle) {}
        MicButton(state: .listening) {}
        MicButton(state: .processing) {}
    }
    .padding()
}
