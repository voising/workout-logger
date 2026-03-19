import SwiftUI

struct VoiceInputSheet: View {
    @Environment(SpeechService.self) private var speechService
    @Environment(SessionManager.self) private var sessionManager

    @AppStorage("preferredWeightUnit") private var preferredWeightUnit = WeightUnit.kg.rawValue
    @State private var showToast = false
    @State private var toastMessage = ""
    @State private var toastStyle: ToastStyle = .success
    @State private var showUndoToast = false
    @State private var undoToastMessage = ""

    let onDismiss: () -> Void

    private let parser = VoiceParser()

    var body: some View {
        Group {
            if let errorInfo = speechErrorInfo {
                speechErrorView(errorInfo)
            } else {
                VoiceInputOverlay(
                    transcribedText: speechService.transcribedText,
                    isListening: isListening,
                    onStop: {
                        speechService.stopListening()
                    },
                    onCancel: {
                        speechService.cancelListening()
                        onDismiss()
                    }
                )
            }
        }
        .toast(isPresented: $showToast, message: toastMessage, style: toastStyle)
        .overlay(alignment: .top) {
            if showUndoToast {
                ToastView("\(undoToastMessage). Tap to undo.", style: .success)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        sessionManager.undoLastSet()
                        withAnimation(AppAnimation.standard) {
                            showUndoToast = false
                        }
                        AppHaptic.success()
                    }
                    .transition(.slideUp)
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                            withAnimation(AppAnimation.standard) {
                                showUndoToast = false
                            }
                        }
                    }
                    .padding(.top, Spacing.xl)
            }
        }
        .animation(AppAnimation.spring, value: showUndoToast)
        .onAppear {
            speechService.onTranscriptionComplete = { text in
                handleTranscription(text)
            }
            speechService.startListening()
        }
        .onDisappear {
            speechService.onTranscriptionComplete = nil
        }
    }

    private var isListening: Bool {
        if case .listening = speechService.status { return true }
        return false
    }

    // MARK: - Speech Error Handling

    private struct SpeechErrorInfo {
        let icon: String
        let title: String
        let message: String
        let actionTitle: String?
        let action: (() -> Void)?
    }

    private var speechErrorInfo: SpeechErrorInfo? {
        switch speechService.status {
        case .denied:
            return SpeechErrorInfo(
                icon: AppIcon.micSlash,
                title: "Microphone Access Denied",
                message: "VoxLift needs microphone and speech recognition access to log your workouts by voice. Open Settings to enable it.",
                actionTitle: "Open Settings",
                action: openAppSettings
            )
        case .error(let message):
            if message.localizedCaseInsensitiveContains("not available") {
                return SpeechErrorInfo(
                    icon: AppIcon.warning,
                    title: "Speech Recognition Unavailable",
                    message: "On-device speech recognition is not available right now. Make sure your device supports it and try again later.",
                    actionTitle: "Try Again",
                    action: { speechService.startListening() }
                )
            }
            if message.localizedCaseInsensitiveContains("audio engine") {
                return SpeechErrorInfo(
                    icon: AppIcon.warning,
                    title: "Audio Error",
                    message: "Could not access the microphone. Close other apps that may be using it and try again.",
                    actionTitle: "Try Again",
                    action: { speechService.startListening() }
                )
            }
            return SpeechErrorInfo(
                icon: AppIcon.error,
                title: "Something Went Wrong",
                message: "\(message)\n\nTry again or restart the app if the problem persists.",
                actionTitle: "Try Again",
                action: { speechService.startListening() }
            )
        default:
            return nil
        }
    }

    private func speechErrorView(_ info: SpeechErrorInfo) -> some View {
        ZStack {
            Color.black.opacity(0.6)
                .ignoresSafeArea()

            EmptyStateView(
                icon: info.icon,
                title: info.title,
                message: info.message,
                actionTitle: info.actionTitle,
                action: info.action
            )
            .padding(Spacing.lg)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: CornerRadius.lg))
            .padding(.horizontal, Spacing.xl)

            VStack {
                HStack {
                    Spacer()
                    Button {
                        speechService.cancelListening()
                        onDismiss()
                    } label: {
                        Image(systemName: AppIcon.close)
                            .font(.title2)
                            .foregroundStyle(.white.opacity(0.7))
                    }
                    .padding(Spacing.lg)
                }
                Spacer()
            }
        }
    }

    private func openAppSettings() {
        guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
        UIApplication.shared.open(url)
    }

    private func handleTranscription(_ text: String) {
        let activeExercises = sessionManager.activeSession?.exercises.map(\.name) ?? []
        let defaultUnit = WeightUnit(rawValue: preferredWeightUnit) ?? .kg

        guard let command = parser.parse(text, activeExercises: activeExercises) else {
            toastMessage = "Couldn't understand that. Try: \"50 reps of pushups\""
            toastStyle = .warning
            showToast = true
            AppHaptic.warning()
            onDismiss()
            return
        }

        switch command {
        case .createSession(let muscleGroup, let exerciseNames):
            let session = sessionManager.createSession(muscleGroup: muscleGroup, exerciseNames: exerciseNames)
            let exerciseList = session.exercises.map(\.name).joined(separator: ", ")
            toastMessage = "Session started: \(exerciseList)"
            toastStyle = .success
            showToast = true
            AppHaptic.success()

        case .logSet(let exerciseName, let reps, let weight, let weightUnit, let setCount):
            let unit = weightUnit ?? defaultUnit
            if let sets = sessionManager.logSetByName(
                exerciseName: exerciseName,
                reps: reps,
                weight: weight,
                weightUnit: weightUnit,
                defaultUnit: defaultUnit,
                setCount: setCount
            ) {
                let setLabel = sets.first?.formattedLabel ?? "\(reps) reps"
                let countLabel = setCount > 1 ? "\(setCount) sets" : setLabel
                undoToastMessage = "\(exerciseName): \(countLabel)"
                showUndoToast = true
                AppHaptic.success()
            } else {
                toastMessage = "No active session. Start one first."
                toastStyle = .error
                showToast = true
                AppHaptic.error()
            }
        }

        onDismiss()
    }
}
