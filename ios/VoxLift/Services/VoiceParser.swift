import Foundation

enum VoiceCommand: Sendable {
    case createSession(muscleGroup: String?, exerciseNames: [String])
    case logSet(exerciseName: String, reps: Int, weight: Double?, weightUnit: WeightUnit?, setCount: Int)
}

struct VoiceParser: Sendable {
    private let dictionary = ExerciseDictionary.shared

    func parse(_ text: String, activeExercises: [String] = []) -> VoiceCommand? {
        let normalized = text.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)

        // Try session creation first
        if let session = parseSessionCreation(normalized) {
            return session
        }

        // Try set logging patterns
        if let set = parseSetLog(normalized, activeExercises: activeExercises) {
            return set
        }

        return nil
    }

    // MARK: - Session Creation

    private func parseSessionCreation(_ text: String) -> VoiceCommand? {
        let sessionTriggers = [
            "today i work", "today i'm working", "today i am working",
            "start", "begin", "new session", "new workout",
            "let's do", "i want to do", "i'll do", "i will do",
            "working on", "work on"
        ]

        let isSessionIntent = sessionTriggers.contains { text.contains($0) }
        guard isSessionIntent else { return nil }

        let muscleGroups = [
            "upper body", "lower body", "full body",
            "chest", "back", "shoulders", "arms", "legs", "core",
            "push", "pull", "chest and back", "arms and shoulders"
        ]

        let muscleGroup = muscleGroups.first { text.contains($0) }
        let foundExercises = dictionary.findExercises(in: text)
        let exerciseNames = foundExercises.map(\.canonical)

        if exerciseNames.isEmpty && muscleGroup == nil {
            return nil
        }

        return .createSession(muscleGroup: muscleGroup, exerciseNames: exerciseNames)
    }

    // MARK: - Set Logging

    private func parseSetLog(_ text: String, activeExercises: [String]) -> VoiceCommand? {
        // Pattern 1: "3 sets of 12 reps of bench press at 80 kg"
        if let cmd = parseMultiSet(text, activeExercises: activeExercises) {
            return cmd
        }

        // Pattern 2: "50 reps of pushups"
        if let cmd = parseSimpleReps(text, activeExercises: activeExercises) {
            return cmd
        }

        // Pattern 3: "bench press 80 kg 12 reps"
        if let cmd = parseExerciseWeightReps(text, activeExercises: activeExercises) {
            return cmd
        }

        // Pattern 4: "12 bench press at 80kg"
        if let cmd = parseRepsExerciseWeight(text, activeExercises: activeExercises) {
            return cmd
        }

        // Pattern 5: "pushups 50"
        if let cmd = parseExerciseNumber(text, activeExercises: activeExercises) {
            return cmd
        }

        return nil
    }

    // Pattern 1: "3 sets of 12 reps of bench press at 80 kg"
    private func parseMultiSet(_ text: String, activeExercises: [String]) -> VoiceCommand? {
        let pattern = #"(\d+)\s*sets?\s*(?:of\s*)?(\d+)\s*(?:reps?\s*(?:of\s*)?)?(.+?)(?:\s*(?:at|@|with)\s*(\d+(?:\.\d+)?)\s*(kg|kgs|kilos?|lbs|pounds?))?$"#

        guard let match = text.firstMatch(pattern) else { return nil }

        let setCount = Int(match[1]) ?? 1
        let reps = Int(match[2]) ?? 0
        let exerciseText = match[3].trimmingCharacters(in: .whitespacesAndNewlines)
        let weightStr = match[4]
        let unitStr = match[5]

        guard reps > 0 else { return nil }

        let exerciseName = resolveExercise(exerciseText, activeExercises: activeExercises) ?? exerciseText
        let weight = weightStr.isEmpty ? nil : Double(weightStr)
        let unit = parseWeightUnit(unitStr)

        return .logSet(exerciseName: exerciseName, reps: reps, weight: weight, weightUnit: unit, setCount: setCount)
    }

    // Pattern 2: "50 reps of pushups"
    private func parseSimpleReps(_ text: String, activeExercises: [String]) -> VoiceCommand? {
        let pattern = #"(\d+)\s*reps?\s*(?:of\s*)(.+?)(?:\s*(?:at|@|with)\s*(\d+(?:\.\d+)?)\s*(kg|kgs|kilos?|lbs|pounds?))?$"#

        guard let match = text.firstMatch(pattern) else { return nil }

        let reps = Int(match[1]) ?? 0
        let exerciseText = match[2].trimmingCharacters(in: .whitespacesAndNewlines)
        let weightStr = match[3]
        let unitStr = match[4]

        guard reps > 0 else { return nil }

        let exerciseName = resolveExercise(exerciseText, activeExercises: activeExercises) ?? exerciseText
        let weight = weightStr.isEmpty ? nil : Double(weightStr)
        let unit = parseWeightUnit(unitStr)

        return .logSet(exerciseName: exerciseName, reps: reps, weight: weight, weightUnit: unit, setCount: 1)
    }

    // Pattern 3: "bench press 80 kg 12 reps"
    private func parseExerciseWeightReps(_ text: String, activeExercises: [String]) -> VoiceCommand? {
        let pattern = #"(.+?)\s+(\d+(?:\.\d+)?)\s*(kg|kgs|kilos?|lbs|pounds?)\s*(\d+)\s*reps?"#

        guard let match = text.firstMatch(pattern) else { return nil }

        let exerciseText = match[1].trimmingCharacters(in: .whitespacesAndNewlines)
        let weight = Double(match[2])
        let unitStr = match[3]
        let reps = Int(match[4]) ?? 0

        guard reps > 0 else { return nil }

        let exerciseName = resolveExercise(exerciseText, activeExercises: activeExercises) ?? exerciseText
        let unit = parseWeightUnit(unitStr)

        return .logSet(exerciseName: exerciseName, reps: reps, weight: weight, weightUnit: unit, setCount: 1)
    }

    // Pattern 4: "12 bench press at 80kg"
    private func parseRepsExerciseWeight(_ text: String, activeExercises: [String]) -> VoiceCommand? {
        let pattern = #"(\d+)\s+(.+?)(?:\s*(?:at|@|with)\s*(\d+(?:\.\d+)?)\s*(kg|kgs|kilos?|lbs|pounds?))?$"#

        guard let match = text.firstMatch(pattern) else { return nil }

        let reps = Int(match[1]) ?? 0
        let exerciseText = match[2].trimmingCharacters(in: .whitespacesAndNewlines)
        let weightStr = match[3]
        let unitStr = match[4]

        guard reps > 0 else { return nil }

        // Must resolve to known exercise to avoid false matches
        guard let exerciseName = resolveExercise(exerciseText, activeExercises: activeExercises) else { return nil }

        let weight = weightStr.isEmpty ? nil : Double(weightStr)
        let unit = parseWeightUnit(unitStr)

        return .logSet(exerciseName: exerciseName, reps: reps, weight: weight, weightUnit: unit, setCount: 1)
    }

    // Pattern 5: "pushups 50"
    private func parseExerciseNumber(_ text: String, activeExercises: [String]) -> VoiceCommand? {
        let pattern = #"(.+?)\s+(\d+)$"#

        guard let match = text.firstMatch(pattern) else { return nil }

        let exerciseText = match[1].trimmingCharacters(in: .whitespacesAndNewlines)
        let reps = Int(match[2]) ?? 0

        guard reps > 0 else { return nil }

        // Must resolve to known exercise to avoid false matches
        guard let exerciseName = resolveExercise(exerciseText, activeExercises: activeExercises) else { return nil }

        return .logSet(exerciseName: exerciseName, reps: reps, weight: nil, weightUnit: nil, setCount: 1)
    }

    // MARK: - Helpers

    private func resolveExercise(_ text: String, activeExercises: [String]) -> String? {
        // First try active exercises (case-insensitive)
        let lowered = text.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        if let active = activeExercises.first(where: { $0.lowercased() == lowered }) {
            return active
        }

        // Then try the dictionary
        if let entry = dictionary.findExercise(text) {
            return entry.canonical
        }

        // Check if any active exercise is a substring match
        if let active = activeExercises.first(where: { lowered.contains($0.lowercased()) || $0.lowercased().contains(lowered) }) {
            return active
        }

        return nil
    }

    private func parseWeightUnit(_ text: String) -> WeightUnit? {
        let lowered = text.lowercased()
        if lowered.isEmpty { return nil }
        if lowered.hasPrefix("kg") || lowered.hasPrefix("kilo") { return .kg }
        if lowered.hasPrefix("lb") || lowered.hasPrefix("pound") { return .lbs }
        return nil
    }
}

// MARK: - Regex Helpers

private extension String {
    func firstMatch(_ pattern: String) -> [String]? {
        guard let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive) else { return nil }
        let range = NSRange(startIndex..., in: self)
        guard let match = regex.firstMatch(in: self, range: range) else { return nil }

        var groups: [String] = []
        for i in 0..<match.numberOfRanges {
            if let range = Range(match.range(at: i), in: self) {
                groups.append(String(self[range]))
            } else {
                groups.append("")
            }
        }
        return groups
    }
}
