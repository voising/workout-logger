import Foundation
import SwiftData

enum WeightUnit: String, Codable, CaseIterable {
    case kg
    case lbs

    var label: String {
        switch self {
        case .kg: "kg"
        case .lbs: "lbs"
        }
    }
}

@Model
final class SetLog {
    var id: UUID
    var reps: Int
    var weight: Double?
    var weightUnitRaw: String
    var setNumber: Int
    var completedAt: Date
    var exercise: ExerciseLog?

    var weightUnit: WeightUnit {
        get { WeightUnit(rawValue: weightUnitRaw) ?? .kg }
        set { weightUnitRaw = newValue.rawValue }
    }

    var formattedLabel: String {
        if let weight {
            return "\(reps)\u{00D7}\(weight.formatted(.number.precision(.fractionLength(0...1))))\(weightUnit.label)"
        }
        return "\(reps) reps"
    }

    init(
        id: UUID = UUID(),
        reps: Int,
        weight: Double? = nil,
        weightUnit: WeightUnit = .kg,
        setNumber: Int,
        completedAt: Date = Date(),
        exercise: ExerciseLog? = nil
    ) {
        self.id = id
        self.reps = reps
        self.weight = weight
        self.weightUnitRaw = weightUnit.rawValue
        self.setNumber = setNumber
        self.completedAt = completedAt
        self.exercise = exercise
    }
}
