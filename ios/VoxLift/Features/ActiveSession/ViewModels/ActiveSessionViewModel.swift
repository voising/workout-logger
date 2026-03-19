import SwiftUI

@Observable
final class ActiveSessionViewModel {
    var expandedExerciseIDs: Set<UUID> = []
    var showVoiceInput = false
    var showEndConfirmation = false
    var showToast = false
    var toastMessage = ""
    var toastStyle: ToastStyle = .info

    func toggleExpanded(_ exerciseID: UUID) {
        if expandedExerciseIDs.contains(exerciseID) {
            expandedExerciseIDs.remove(exerciseID)
        } else {
            expandedExerciseIDs.insert(exerciseID)
        }
        AppHaptic.light()
    }

    func isExpanded(_ exerciseID: UUID) -> Bool {
        expandedExerciseIDs.contains(exerciseID)
    }
}
