import SwiftUI

@Observable
final class HistoryViewModel {
    var searchText = ""
    var selectedMuscleGroup: String?

    struct WeekGroup: Identifiable {
        let id: Date
        let label: String
        let sessions: [WorkoutSession]
    }

    func groupedSessions(from sessions: [WorkoutSession]) -> [WeekGroup] {
        let filtered = filteredSessions(from: sessions)
        let calendar = Calendar.current

        let grouped = Dictionary(grouping: filtered) { session in
            calendar.startOfWeek(for: session.date)
        }

        return grouped
            .map { (weekStart, sessions) in
                WeekGroup(
                    id: weekStart,
                    label: weekLabel(for: weekStart),
                    sessions: sessions.sorted { $0.date > $1.date }
                )
            }
            .sorted { $0.id > $1.id }
    }

    private func filteredSessions(from sessions: [WorkoutSession]) -> [WorkoutSession] {
        var result = sessions

        if !searchText.isEmpty {
            result = result.filter { session in
                session.exercises.contains { exercise in
                    exercise.name.localizedCaseInsensitiveContains(searchText)
                }
            }
        }

        if let muscleGroup = selectedMuscleGroup {
            result = result.filter { $0.muscleGroup?.lowercased() == muscleGroup.lowercased() }
        }

        return result
    }

    private func weekLabel(for date: Date) -> String {
        let calendar = Calendar.current
        if calendar.isDate(date, equalTo: Date(), toGranularity: .weekOfYear) {
            return "This Week"
        }

        let lastWeek = calendar.date(byAdding: .weekOfYear, value: -1, to: Date())!
        if calendar.isDate(date, equalTo: lastWeek, toGranularity: .weekOfYear) {
            return "Last Week"
        }

        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        let endOfWeek = calendar.date(byAdding: .day, value: 6, to: date)!
        return "\(formatter.string(from: date)) – \(formatter.string(from: endOfWeek))"
    }

    var muscleGroups: [String] {
        ["upper body", "lower body", "full body", "chest", "back", "shoulders", "arms", "legs", "core", "push", "pull"]
    }
}

private extension Calendar {
    func startOfWeek(for date: Date) -> Date {
        let components = dateComponents([.yearForWeekOfYear, .weekOfYear], from: date)
        return self.date(from: components) ?? date
    }
}
