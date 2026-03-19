import SwiftUI

/// Full-screen overlay shown during voice input.
/// Displays real-time transcription and visual feedback.
struct VoiceInputOverlay: View {
    let transcribedText: String
    let isListening: Bool
    let onStop: () -> Void
    let onCancel: () -> Void

    var body: some View {
        ZStack {
            // Dimmed background
            Color.black.opacity(0.6)
                .ignoresSafeArea()
                .onTapGesture(perform: onCancel)

            VStack(spacing: Spacing.xxl) {
                Spacer()

                // Transcription display
                VStack(spacing: Spacing.md) {
                    if transcribedText.isEmpty {
                        Text("Listening...")
                            .font(AppFont.title2)
                            .foregroundStyle(.white.opacity(0.6))
                    } else {
                        Text(transcribedText)
                            .font(AppFont.title2)
                            .foregroundStyle(.white)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, Spacing.xl)
                    }
                }
                .frame(minHeight: 100)

                // Waveform visualization placeholder
                if isListening {
                    HStack(spacing: 4) {
                        ForEach(0..<5, id: \.self) { index in
                            WaveformBar(delay: Double(index) * 0.1)
                        }
                    }
                    .frame(height: 40)
                }

                Spacer()

                // Stop / Cancel buttons
                VStack(spacing: Spacing.lg) {
                    MicButton(state: isListening ? .listening : .processing) {
                        onStop()
                    }

                    Button(action: onCancel) {
                        Text("Cancel")
                            .font(AppFont.bodyLarge)
                            .foregroundStyle(.white.opacity(0.7))
                    }
                }
                .padding(.bottom, Spacing.xxxl)
            }
        }
    }
}

// MARK: - Waveform Bar

struct WaveformBar: View {
    let delay: Double
    @State private var height: CGFloat = 8

    var body: some View {
        RoundedRectangle(cornerRadius: 2)
            .fill(Color.brandPrimary)
            .frame(width: 4, height: height)
            .onAppear {
                withAnimation(
                    .easeInOut(duration: 0.4)
                    .repeatForever(autoreverses: true)
                    .delay(delay)
                ) {
                    height = CGFloat.random(in: 12...36)
                }
            }
    }
}

#Preview {
    VoiceInputOverlay(
        transcribedText: "50 reps of pushups",
        isListening: true,
        onStop: {},
        onCancel: {}
    )
}
