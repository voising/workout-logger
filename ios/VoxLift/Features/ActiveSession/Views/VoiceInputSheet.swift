import SwiftUI

struct VoiceInputSheet: View {
    @Environment(SpeechService.self) private var speechService
    @Environment(SessionManager.self) private var sessionManager

    @AppStorage("preferredWeightUnit") private var preferredWeightUnit = WeightUnit.kg.rawValue
    @State private var showToast = false
    @State private var toastMessage = ""
    @State private var toastStyle: ToastStyle = .success
    @State private var showUndoToast = false

    let onDismiss: () -> Void

    private let parser = VoiceParser()

    var body: some View {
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
        .toast(isPresented: $showToast, message: toastMessage, style: toastStyle)
        .toast(isPresented: $showUndoToast, message: "Set logged. Tap to undo.", style: .success, duration: 5)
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
                toastMessage = "\(exerciseName): \(countLabel)"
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
