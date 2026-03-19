import SwiftUI

struct HomeScreen: View {
    @Environment(SessionManager.self) private var sessionManager
    @Environment(SpeechService.self) private var speechService
    @State private var showVoiceInput = false
    @State private var showErrorToast = false
    @State private var errorToastMessage = ""

    var body: some View {
        NavigationStack {
            Group {
                if let activeSession = sessionManager.activeSession {
                    ActiveSessionView(session: activeSession)
                } else {
                    noActiveSessionView
                }
            }
            .navigationTitle("VoxLift")
            .toast(isPresented: $showErrorToast, message: errorToastMessage, style: .error, duration: 4)
            .onChange(of: speechServiceErrorMessage) { _, newValue in
                if let message = newValue {
                    errorToastMessage = message
                    showErrorToast = true
                    AppHaptic.error()
                }
            }
        }
    }

    /// Extracts an actionable error message from the speech service status, if any.
    private var speechServiceErrorMessage: String? {
        switch speechService.status {
        case .error(let message):
            return message
        case .denied:
            return "Microphone access denied. Open Settings to enable it."
        default:
            return nil
        }
    }

    private var noActiveSessionView: some View {
        ScrollView {
            VStack(spacing: Spacing.xxl) {
                // Start workout CTA
                VStack(spacing: Spacing.lg) {
                    MicButton(state: .idle) {
                        showVoiceInput = true
                    }

                    Text("Start a workout")
                        .font(AppFont.title2)
                        .foregroundStyle(Color.textPrimary)

                    Text("Tap the mic and say what you'll work on today")
                        .font(AppFont.bodyDefault)
                        .foregroundStyle(Color.textSecondary)
                        .multilineTextAlignment(.center)
                        .accessibilityHidden(true)
                }
                .padding(.top, Spacing.xxxl)

                // Recent sessions
                recentSessionsSection
            }
            .padding(.horizontal, Spacing.lg)
        }
        .fullScreenCover(isPresented: $showVoiceInput) {
            VoiceInputSheet {
                showVoiceInput = false
            }
        }
    }

    private var recentSessionsSection: some View {
        let recent = sessionManager.recentSessions(limit: 7)

        return Group {
            if !recent.isEmpty {
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("Recent")
                        .font(AppFont.title3)
                        .foregroundStyle(Color.textPrimary)

                    ForEach(recent) { session in
                        NavigationLink {
                            SessionDetailView(session: session)
                        } label: {
                            SessionSummaryCard(
                                date: session.date,
                                muscleGroup: session.muscleGroup,
                                exerciseCount: session.exercises.count,
                                totalSets: session.totalSets,
                                duration: session.duration,
                                onTap: {}
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }
}
