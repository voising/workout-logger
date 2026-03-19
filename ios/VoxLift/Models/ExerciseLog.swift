import Foundation
import SwiftData

@Model
final class ExerciseLog {
    var id: UUID
    var name: String
    var order: Int
    var session: WorkoutSession?
    @Relationship(deleteRule: .cascade, inverse: \SetLog.exercise)
    var sets: [SetLog]

    var totalReps: Int {
        sets.reduce(0) { $0 + $1.reps }
    }

    var totalVolume: Double {
        sets.reduce(0) { total, set in
            total + Double(set.reps) * (set.weight ?? 0)
        }
    }

    var sortedSets: [SetLog] {
        sets.sorted { $0.setNumber < $1.setNumber }
    }

    init(
        id: UUID = UUID(),
        name: String,
        order: Int,
        session: WorkoutSession? = nil,
        sets: [SetLog] = []
    ) {
        self.id = id
        self.name = name
        self.order = order
        self.session = session
        self.sets = sets
    }
}
