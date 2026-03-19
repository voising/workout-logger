import Foundation
import SwiftData
import WidgetKit

@MainActor
@Observable
final class SessionManager {
    private var modelContext: ModelContext

    private(set) var activeSession: WorkoutSession?
    private(set) var lastUndoableSet: (setLog: SetLog, exerciseLog: ExerciseLog)?

    private var autoEndTimer: Timer?
    private let autoEndInterval: TimeInterval = 3 * 60 * 60 // 3 hours

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        loadActiveSession()
        checkAutoEnd()
    }

    // MARK: - Session CRUD

    func createSession(muscleGroup: String?, exerciseNames: [String]) -> WorkoutSession {
        // End any existing active session
        if let existing = activeSession {
            endSession(existing)
        }

        let session = WorkoutSession(muscleGroup: muscleGroup)

        for (index, name) in exerciseNames.enumerated() {
            let exercise = ExerciseLog(name: name, order: index, session: session)
            session.exercises.append(exercise)
        }

        modelContext.insert(session)
        save()
        activeSession = session
        startAutoEndTimer()
        reloadWidget()

        return session
    }

    func endSession(_ session: WorkoutSession? = nil) {
        let target = session ?? activeSession
        guard let target, target.isActive else { return }

        target.endedAt = Date()
        save()

        if target.id == activeSession?.id {
            activeSession = nil
        }

        cancelAutoEndTimer()
        reloadWidget()
    }

    func deleteSession(_ session: WorkoutSession) {
        if session.id == activeSession?.id {
            activeSession = nil
        }
        modelContext.delete(session)
        save()
        reloadWidget()
    }

    // MARK: - Exercise CRUD

    func addExercise(name: String, to session: WorkoutSession? = nil) -> ExerciseLog {
        let target = session ?? activeSession!
        let order = target.exercises.count
        let exercise = ExerciseLog(name: name, order: order, session: target)
        target.exercises.append(exercise)
        save()
        return exercise
    }

    func removeExercise(_ exercise: ExerciseLog) {
        if let session = exercise.session {
            session.exercises.removeAll { $0.id == exercise.id }
        }
        modelContext.delete(exercise)
        save()
    }

    // MARK: - Set Logging

    @discardableResult
    func logSet(
        exercise: ExerciseLog,
        reps: Int,
        weight: Double?,
        weightUnit: WeightUnit,
        setCount: Int = 1
    ) -> [SetLog] {
        var logged: [SetLog] = []
        let startNumber = exercise.sets.count + 1

        for i in 0..<setCount {
            let setLog = SetLog(
                reps: reps,
                weight: weight,
                weightUnit: weightUnit,
                setNumber: startNumber + i,
                exercise: exercise
            )
            exercise.sets.append(setLog)
            logged.append(setLog)
        }

        if let last = logged.last {
            lastUndoableSet = (setLog: last, exerciseLog: exercise)
        }

        save()
        resetAutoEndTimer()
        reloadWidget()

        return logged
    }

    func logSetByName(
        exerciseName: String,
        reps: Int,
        weight: Double?,
        weightUnit: WeightUnit?,
        defaultUnit: WeightUnit,
        setCount: Int = 1
    ) -> [SetLog]? {
        guard let session = activeSession else { return nil }

        let unit = weightUnit ?? defaultUnit

        // Find matching exercise in active session
        let lowered = exerciseName.lowercased()
        if let exercise = session.exercises.first(where: { $0.name.lowercased() == lowered }) {
            return logSet(exercise: exercise, reps: reps, weight: weight, weightUnit: unit, setCount: setCount)
        }

        // Try fuzzy match against active exercises
        let dictionary = ExerciseDictionary.shared
        if let entry = dictionary.findExercise(exerciseName) {
            if let exercise = session.exercises.first(where: { $0.name.lowercased() == entry.canonical }) {
                return logSet(exercise: exercise, reps: reps, weight: weight, weightUnit: unit, setCount: setCount)
            }
        }

        // Exercise not in session — add it
        let exercise = addExercise(name: exerciseName)
        return logSet(exercise: exercise, reps: reps, weight: weight, weightUnit: unit, setCount: setCount)
    }

    func undoLastSet() {
        guard let (setLog, exerciseLog) = lastUndoableSet else { return }

        exerciseLog.sets.removeAll { $0.id == setLog.id }
        modelContext.delete(setLog)
        save()
        lastUndoableSet = nil
        reloadWidget()
    }

    // MARK: - Queries

    func recentSessions(limit: Int = 10) -> [WorkoutSession] {
        var descriptor = FetchDescriptor<WorkoutSession>(
            predicate: #Predicate { $0.endedAt != nil },
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )
        descriptor.fetchLimit = limit
        return (try? modelContext.fetch(descriptor)) ?? []
    }

    func allSessions() -> [WorkoutSession] {
        let descriptor = FetchDescriptor<WorkoutSession>(
            predicate: #Predicate { $0.endedAt != nil },
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )
        return (try? modelContext.fetch(descriptor)) ?? []
    }

    func sessionsContaining(exerciseName: String) -> [WorkoutSession] {
        let sessions = allSessions()
        return sessions.filter { session in
            session.exercises.contains { $0.name.localizedCaseInsensitiveContains(exerciseName) }
        }
    }

    // MARK: - Private

    private func loadActiveSession() {
        let descriptor = FetchDescriptor<WorkoutSession>(
            predicate: #Predicate { $0.endedAt == nil },
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )

        if let sessions = try? modelContext.fetch(descriptor) {
            // Enforce single active session invariant
            activeSession = sessions.first
            for session in sessions.dropFirst() {
                session.endedAt = session.date
            }
            if sessions.count > 1 { save() }
        }

        if activeSession != nil {
            startAutoEndTimer()
        }
    }

    private func checkAutoEnd() {
        guard let session = activeSession else { return }
        let elapsed = Date().timeIntervalSince(session.date)
        let lastActivity = session.exercises
            .flatMap(\.sets)
            .map(\.completedAt)
            .max() ?? session.date

        if Date().timeIntervalSince(lastActivity) >= autoEndInterval {
            session.endedAt = lastActivity.addingTimeInterval(autoEndInterval)
            activeSession = nil
            save()
            reloadWidget()
        }
    }

    private func startAutoEndTimer() {
        cancelAutoEndTimer()
        autoEndTimer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { [weak self] _ in
            self?.checkAutoEnd()
        }
    }

    private func resetAutoEndTimer() {
        startAutoEndTimer()
    }

    private func cancelAutoEndTimer() {
        autoEndTimer?.invalidate()
        autoEndTimer = nil
    }

    private func save() {
        try? modelContext.save()
    }

    private func reloadWidget() {
        WidgetCenter.shared.reloadAllTimelines()
    }
}
