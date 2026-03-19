import Foundation

struct ExerciseEntry: Sendable {
    let canonical: String
    let aliases: [String]
    let muscleGroup: String?
}

@Observable
final class ExerciseDictionary: @unchecked Sendable {
    static let shared = ExerciseDictionary()

    let exercises: [ExerciseEntry] = [
        // Chest
        ExerciseEntry(canonical: "bench press", aliases: ["bench", "barbell bench press", "flat bench", "chest press"], muscleGroup: "chest"),
        ExerciseEntry(canonical: "incline bench press", aliases: ["incline bench", "incline press", "incline barbell bench"], muscleGroup: "chest"),
        ExerciseEntry(canonical: "dumbbell bench press", aliases: ["dumbbell bench", "db bench", "db bench press"], muscleGroup: "chest"),
        ExerciseEntry(canonical: "incline dumbbell press", aliases: ["incline db press", "incline dumbbell bench"], muscleGroup: "chest"),
        ExerciseEntry(canonical: "chest fly", aliases: ["dumbbell fly", "db fly", "chest flyes", "pec fly", "flyes"], muscleGroup: "chest"),
        ExerciseEntry(canonical: "cable crossover", aliases: ["cable cross", "cable fly", "cable flyes"], muscleGroup: "chest"),
        ExerciseEntry(canonical: "pushups", aliases: ["push ups", "push-ups", "pushup", "push up", "push-up"], muscleGroup: "chest"),
        ExerciseEntry(canonical: "dips", aliases: ["chest dips", "parallel dips", "dip"], muscleGroup: "chest"),

        // Back
        ExerciseEntry(canonical: "pull ups", aliases: ["pullups", "pull-ups", "pullup", "pull-up", "chin ups", "chinups", "chin-ups"], muscleGroup: "back"),
        ExerciseEntry(canonical: "lat pulldown", aliases: ["pulldown", "lat pull down", "lat pull-down", "cable pulldown"], muscleGroup: "back"),
        ExerciseEntry(canonical: "barbell row", aliases: ["bent over row", "bent row", "barbell bent over row", "bb row"], muscleGroup: "back"),
        ExerciseEntry(canonical: "dumbbell row", aliases: ["db row", "one arm row", "single arm row", "one arm dumbbell row"], muscleGroup: "back"),
        ExerciseEntry(canonical: "cable row", aliases: ["seated cable row", "seated row", "low row"], muscleGroup: "back"),
        ExerciseEntry(canonical: "deadlift", aliases: ["conventional deadlift", "barbell deadlift", "dead lift"], muscleGroup: "back"),
        ExerciseEntry(canonical: "romanian deadlift", aliases: ["rdl", "romanian dead lift", "stiff leg deadlift"], muscleGroup: "back"),
        ExerciseEntry(canonical: "t-bar row", aliases: ["t bar row", "tbar row", "landmine row"], muscleGroup: "back"),

        // Shoulders
        ExerciseEntry(canonical: "overhead press", aliases: ["ohp", "shoulder press", "military press", "barbell press", "standing press"], muscleGroup: "shoulders"),
        ExerciseEntry(canonical: "dumbbell shoulder press", aliases: ["db shoulder press", "seated dumbbell press", "db press"], muscleGroup: "shoulders"),
        ExerciseEntry(canonical: "lateral raise", aliases: ["lateral raises", "side raise", "side raises", "lat raise", "lat raises"], muscleGroup: "shoulders"),
        ExerciseEntry(canonical: "front raise", aliases: ["front raises", "front delt raise"], muscleGroup: "shoulders"),
        ExerciseEntry(canonical: "rear delt fly", aliases: ["reverse fly", "reverse flyes", "rear delt flyes", "rear delts"], muscleGroup: "shoulders"),
        ExerciseEntry(canonical: "face pull", aliases: ["face pulls", "facepull", "facepulls"], muscleGroup: "shoulders"),
        ExerciseEntry(canonical: "shrugs", aliases: ["shrug", "barbell shrugs", "dumbbell shrugs", "db shrugs", "trap shrugs"], muscleGroup: "shoulders"),

        // Arms
        ExerciseEntry(canonical: "bicep curl", aliases: ["biceps curl", "bicep curls", "biceps curls", "curls", "curl", "barbell curl", "barbell curls"], muscleGroup: "arms"),
        ExerciseEntry(canonical: "dumbbell curl", aliases: ["db curl", "db curls", "dumbbell curls"], muscleGroup: "arms"),
        ExerciseEntry(canonical: "hammer curl", aliases: ["hammer curls", "hammers"], muscleGroup: "arms"),
        ExerciseEntry(canonical: "preacher curl", aliases: ["preacher curls", "ez bar curl", "ez curl"], muscleGroup: "arms"),
        ExerciseEntry(canonical: "tricep pushdown", aliases: ["triceps pushdown", "cable pushdown", "rope pushdown", "tricep push down"], muscleGroup: "arms"),
        ExerciseEntry(canonical: "tricep extension", aliases: ["triceps extension", "overhead tricep extension", "skull crusher", "skull crushers", "skullcrushers"], muscleGroup: "arms"),
        ExerciseEntry(canonical: "close grip bench press", aliases: ["close grip bench", "cgbp", "close grip"], muscleGroup: "arms"),

        // Legs
        ExerciseEntry(canonical: "squat", aliases: ["squats", "back squat", "back squats", "barbell squat", "barbell squats"], muscleGroup: "legs"),
        ExerciseEntry(canonical: "front squat", aliases: ["front squats", "barbell front squat"], muscleGroup: "legs"),
        ExerciseEntry(canonical: "leg press", aliases: ["leg press machine", "legpress"], muscleGroup: "legs"),
        ExerciseEntry(canonical: "lunges", aliases: ["lunge", "walking lunges", "walking lunge", "dumbbell lunges"], muscleGroup: "legs"),
        ExerciseEntry(canonical: "bulgarian split squat", aliases: ["split squat", "split squats", "bulgarian split squats", "rear foot elevated split squat"], muscleGroup: "legs"),
        ExerciseEntry(canonical: "leg extension", aliases: ["leg extensions", "quad extension", "quad extensions"], muscleGroup: "legs"),
        ExerciseEntry(canonical: "leg curl", aliases: ["leg curls", "hamstring curl", "hamstring curls", "lying leg curl"], muscleGroup: "legs"),
        ExerciseEntry(canonical: "calf raise", aliases: ["calf raises", "standing calf raise", "seated calf raise", "calf press"], muscleGroup: "legs"),
        ExerciseEntry(canonical: "hip thrust", aliases: ["hip thrusts", "barbell hip thrust", "glute bridge", "glute bridges"], muscleGroup: "legs"),
        ExerciseEntry(canonical: "goblet squat", aliases: ["goblet squats", "db goblet squat"], muscleGroup: "legs"),

        // Core
        ExerciseEntry(canonical: "plank", aliases: ["planks", "front plank", "elbow plank"], muscleGroup: "core"),
        ExerciseEntry(canonical: "crunches", aliases: ["crunch", "ab crunch", "ab crunches"], muscleGroup: "core"),
        ExerciseEntry(canonical: "sit ups", aliases: ["situps", "sit-ups", "situp", "sit-up", "sit up"], muscleGroup: "core"),
        ExerciseEntry(canonical: "leg raise", aliases: ["leg raises", "hanging leg raise", "hanging leg raises", "lying leg raise"], muscleGroup: "core"),
        ExerciseEntry(canonical: "russian twist", aliases: ["russian twists"], muscleGroup: "core"),
        ExerciseEntry(canonical: "ab wheel", aliases: ["ab wheel rollout", "ab rollout", "ab roller"], muscleGroup: "core"),
        ExerciseEntry(canonical: "cable crunch", aliases: ["cable crunches", "kneeling cable crunch"], muscleGroup: "core"),

        // Full Body / Compound
        ExerciseEntry(canonical: "clean and press", aliases: ["clean & press", "clean press"], muscleGroup: "full body"),
        ExerciseEntry(canonical: "power clean", aliases: ["power cleans", "clean", "cleans"], muscleGroup: "full body"),
        ExerciseEntry(canonical: "burpees", aliases: ["burpee"], muscleGroup: "full body"),
        ExerciseEntry(canonical: "kettlebell swing", aliases: ["kettlebell swings", "kb swing", "kb swings"], muscleGroup: "full body"),
        ExerciseEntry(canonical: "farmer's walk", aliases: ["farmers walk", "farmer walk", "farmer's carry", "farmers carry"], muscleGroup: "full body"),
    ]

    func findExercise(_ input: String) -> ExerciseEntry? {
        let normalized = input.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)

        // Exact match on canonical or alias
        if let exact = exercises.first(where: { entry in
            entry.canonical == normalized || entry.aliases.contains(normalized)
        }) {
            return exact
        }

        // Fuzzy match — find best Levenshtein match
        var bestMatch: ExerciseEntry?
        var bestDistance = Int.max

        for entry in exercises {
            let allNames = [entry.canonical] + entry.aliases
            for name in allNames {
                let distance = levenshteinDistance(normalized, name)
                let threshold = max(2, name.count / 4)
                if distance < bestDistance && distance <= threshold {
                    bestDistance = distance
                    bestMatch = entry
                }
            }
        }

        return bestMatch
    }

    func findExercises(in text: String) -> [ExerciseEntry] {
        let normalized = text.lowercased()
        var found: [ExerciseEntry] = []

        for entry in exercises {
            let allNames = [entry.canonical] + entry.aliases
            for name in allNames {
                if normalized.contains(name) {
                    if !found.contains(where: { $0.canonical == entry.canonical }) {
                        found.append(entry)
                    }
                    break
                }
            }
        }

        return found
    }

    private func levenshteinDistance(_ s1: String, _ s2: String) -> Int {
        let a = Array(s1)
        let b = Array(s2)
        let m = a.count
        let n = b.count

        if m == 0 { return n }
        if n == 0 { return m }

        var prev = Array(0...n)
        var curr = Array(repeating: 0, count: n + 1)

        for i in 1...m {
            curr[0] = i
            for j in 1...n {
                let cost = a[i - 1] == b[j - 1] ? 0 : 1
                curr[j] = min(
                    prev[j] + 1,
                    curr[j - 1] + 1,
                    prev[j - 1] + cost
                )
            }
            prev = curr
        }

        return prev[n]
    }
}
