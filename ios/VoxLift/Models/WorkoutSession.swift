import Foundation
import SwiftData

@Model
final class WorkoutSession {
    var id: UUID
    var date: Date
    var muscleGroup: String?
    var endedAt: Date?
    @Relationship(deleteRule: .cascade, inverse: \ExerciseLog.session)
    var exercises: [ExerciseLog]

    var isActive: Bool { endedAt == nil }

    var duration: TimeInterval? {
        guard let endedAt else { return nil }
        return endedAt.timeIntervalSince(date)
    }

    var activeDuration: TimeInterval {
        let end = endedAt ?? Date()
        return end.timeIntervalSince(date)
    }

    var totalSets: Int {
        exercises.reduce(0) { $0 + $1.sets.count }
    }

    var totalVolume: Double {
        exercises.reduce(0) { $0 + $1.totalVolume }
    }

    init(
        id: UUID = UUID(),
        date: Date = Date(),
        muscleGroup: String? = nil,
        endedAt: Date? = nil,
        exercises: [ExerciseLog] = []
    ) {
        self.id = id
        self.date = date
        self.muscleGroup = muscleGroup
        self.endedAt = endedAt
        self.exercises = exercises
    }
}
