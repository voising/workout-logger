import SwiftUI

@MainActor
@Observable
final class StatsViewModel {
    // MARK: - Volume Over Time

    struct WeeklyVolume: Identifiable {
        let id = UUID()
        let weekStart: Date
        let volume: Double
        let label: String
    }

    // MARK: - Workout Frequency

    struct DayActivity: Identifiable {
        let id = UUID()
        let date: Date
        let sessionCount: Int
    }

    // MARK: - Personal Records

    struct PersonalRecord: Identifiable {
        let id = UUID()
        let exerciseName: String
        let maxWeight: Double
        let maxWeightUnit: String
        let maxReps: Int
        let totalSets: Int
    }

    // MARK: - Duration Trend

    struct SessionDuration: Identifiable {
        let id = UUID()
        let date: Date
        let minutes: Int
    }

    // MARK: - Muscle Group Split

    struct MuscleGroupSlice: Identifiable {
        let id = UUID()
        let group: String
        let count: Int
        let color: Color
    }

    // MARK: - Computed Data

    func weeklyVolumes(from sessions: [WorkoutSession], weeks: Int = 8) -> [WeeklyVolume] {
        let calendar = Calendar.current
        let now = Date()
        var result: [WeeklyVolume] = []

        for i in 0..<weeks {
            let weekStart = calendar.date(byAdding: .weekOfYear, value: -i, to: calendar.startOfWeek(for: now))!
            let weekEnd = calendar.date(byAdding: .day, value: 7, to: weekStart)!

            let weekSessions = sessions.filter { $0.date >= weekStart && $0.date < weekEnd }
            let volume = weekSessions.reduce(0.0) { $0 + $1.totalVolume }

            let formatter = DateFormatter()
            formatter.dateFormat = "MMM d"
            let label = formatter.string(from: weekStart)

            result.append(WeeklyVolume(weekStart: weekStart, volume: volume, label: label))
        }

        return result.reversed()
    }

    func activityDays(from sessions: [WorkoutSession], days: Int = 84) -> [DayActivity] {
        let calendar = Calendar.current
        let now = calendar.startOfDay(for: Date())
        var result: [DayActivity] = []

        for i in 0..<days {
            let date = calendar.date(byAdding: .day, value: -i, to: now)!
            let count = sessions.filter { calendar.isDate($0.date, inSameDayAs: date) }.count
            result.append(DayActivity(date: date, sessionCount: count))
        }

        return result.reversed()
    }

    func personalRecords(from sessions: [WorkoutSession]) -> [PersonalRecord] {
        var exerciseData: [String: (maxWeight: Double, maxWeightUnit: String, maxReps: Int, totalSets: Int)] = [:]

        for session in sessions {
            for exercise in session.exercises {
                let name = exercise.name.lowercased()
                var current = exerciseData[name] ?? (maxWeight: 0, maxWeightUnit: "kg", maxReps: 0, totalSets: 0)

                for set in exercise.sets {
                    if let weight = set.weight, weight > current.maxWeight {
                        current.maxWeight = weight
                        current.maxWeightUnit = set.weightUnit.label
                    }
                    if set.reps > current.maxReps {
                        current.maxReps = set.reps
                    }
                    current.totalSets += 1
                }

                exerciseData[name] = current
            }
        }

        return exerciseData
            .map { PersonalRecord(
                exerciseName: $0.key.capitalized,
                maxWeight: $0.value.maxWeight,
                maxWeightUnit: $0.value.maxWeightUnit,
                maxReps: $0.value.maxReps,
                totalSets: $0.value.totalSets
            )}
            .sorted { $0.totalSets > $1.totalSets }
    }

    func sessionDurations(from sessions: [WorkoutSession], limit: Int = 20) -> [SessionDuration] {
        sessions
            .prefix(limit)
            .compactMap { session -> SessionDuration? in
                guard let duration = session.duration else { return nil }
                return SessionDuration(date: session.date, minutes: Int(duration) / 60)
            }
            .reversed()
    }

    func muscleGroupSplit(from sessions: [WorkoutSession]) -> [MuscleGroupSlice] {
        let colors: [Color] = [.brandPrimary, .brandSecondary, .brandTertiary, .success, .info, .warning, .error]

        var counts: [String: Int] = [:]
        for session in sessions {
            let group = session.muscleGroup ?? "untagged"
            counts[group, default: 0] += 1
        }

        return counts
            .sorted { $0.value > $1.value }
            .enumerated()
            .map { (index, entry) in
                MuscleGroupSlice(
                    group: entry.key.capitalized,
                    count: entry.value,
                    color: colors[index % colors.count]
                )
            }
    }

    // MARK: - Summary Stats

    struct OverviewStats {
        let totalSessions: Int
        let totalSets: Int
        let totalVolume: Double
        let currentStreak: Int
        let longestStreak: Int
        let averageDuration: Int // minutes
    }

    func overview(from sessions: [WorkoutSession]) -> OverviewStats {
        let totalSets = sessions.reduce(0) { $0 + $1.totalSets }
        let totalVolume = sessions.reduce(0.0) { $0 + $1.totalVolume }

        let durations = sessions.compactMap { $0.duration }
        let avgDuration = durations.isEmpty ? 0 : Int(durations.reduce(0, +) / Double(durations.count)) / 60

        let (current, longest) = calculateStreaks(from: sessions)

        return OverviewStats(
            totalSessions: sessions.count,
            totalSets: totalSets,
            totalVolume: totalVolume,
            currentStreak: current,
            longestStreak: longest,
            averageDuration: avgDuration
        )
    }

    private func calculateStreaks(from sessions: [WorkoutSession]) -> (current: Int, longest: Int) {
        guard !sessions.isEmpty else { return (0, 0) }

        let calendar = Calendar.current
        let sessionDays = Set(sessions.map { calendar.startOfDay(for: $0.date) }).sorted(by: >)

        var currentStreak = 0
        var longestStreak = 0
        var streak = 0
        var checkDate = calendar.startOfDay(for: Date())

        // Allow today or yesterday to start the current streak
        let todayHasSession = sessionDays.contains(checkDate)
        if !todayHasSession {
            checkDate = calendar.date(byAdding: .day, value: -1, to: checkDate)!
        }

        for day in sessionDays {
            if calendar.isDate(day, inSameDayAs: checkDate) {
                streak += 1
                checkDate = calendar.date(byAdding: .day, value: -1, to: checkDate)!
            } else if day < checkDate {
                if currentStreak == 0 { currentStreak = streak }
                longestStreak = max(longestStreak, streak)
                streak = 1
                checkDate = calendar.date(byAdding: .day, value: -1, to: day)!
            }
        }

        if currentStreak == 0 { currentStreak = streak }
        longestStreak = max(longestStreak, streak)

        return (currentStreak, longestStreak)
    }
}

private extension Calendar {
    func startOfWeek(for date: Date) -> Date {
        let components = dateComponents([.yearForWeekOfYear, .weekOfYear], from: date)
        return self.date(from: components) ?? date
    }
}
