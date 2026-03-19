import WidgetKit
import SwiftUI
import SwiftData

struct VoxLiftWidgetEntry: TimelineEntry {
    let date: Date
    let daysSinceLastWorkout: Int?
    let streak: Int
    let activeSessionExercises: [String]
    let activeSessionSets: Int
}

struct VoxLiftWidgetProvider: TimelineProvider {
    private let modelContainer: ModelContainer? = {
        let schema = Schema([WorkoutSession.self, ExerciseLog.self, SetLog.self])
        let config = ModelConfiguration(
            "VoxLift",
            schema: schema,
            groupContainer: .identifier("group.com.railssquad.voxlift")
        )
        return try? ModelContainer(for: schema, configurations: [config])
    }()

    func placeholder(in context: Context) -> VoxLiftWidgetEntry {
        VoxLiftWidgetEntry(date: Date(), daysSinceLastWorkout: 1, streak: 5, activeSessionExercises: [], activeSessionSets: 0)
    }

    func getSnapshot(in context: Context, completion: @escaping (VoxLiftWidgetEntry) -> Void) {
        completion(makeEntry())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<VoxLiftWidgetEntry>) -> Void) {
        let entry = makeEntry()
        let nextUpdate = Calendar.current.date(byAdding: .minute, value: 30, to: Date()) ?? Date()
        completion(Timeline(entries: [entry], policy: .after(nextUpdate)))
    }

    private func makeEntry() -> VoxLiftWidgetEntry {
        guard let container = modelContainer else {
            return VoxLiftWidgetEntry(date: Date(), daysSinceLastWorkout: nil, streak: 0, activeSessionExercises: [], activeSessionSets: 0)
        }

        let context = ModelContext(container)

        // Active session
        let activeDescriptor = FetchDescriptor<WorkoutSession>(
            predicate: #Predicate { $0.endedAt == nil }
        )
        let activeSession = try? context.fetch(activeDescriptor).first

        // Last completed session
        var completedDescriptor = FetchDescriptor<WorkoutSession>(
            predicate: #Predicate { $0.endedAt != nil },
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )
        completedDescriptor.fetchLimit = 30

        let completed = (try? context.fetch(completedDescriptor)) ?? []

        let daysSince: Int? = completed.first.map { session in
            Calendar.current.dateComponents([.day], from: session.date, to: Date()).day ?? 0
        }

        let streak = calculateStreak(from: completed)

        return VoxLiftWidgetEntry(
            date: Date(),
            daysSinceLastWorkout: daysSince,
            streak: streak,
            activeSessionExercises: activeSession?.exercises.map(\.name.capitalized) ?? [],
            activeSessionSets: activeSession?.totalSets ?? 0
        )
    }

    private func calculateStreak(from sessions: [WorkoutSession]) -> Int {
        guard !sessions.isEmpty else { return 0 }

        let calendar = Calendar.current
        var streak = 0
        var checkDate = calendar.startOfDay(for: Date())

        // Allow today to count
        let todayHasSession = sessions.contains { calendar.isDate($0.date, inSameDayAs: checkDate) }
        if !todayHasSession {
            checkDate = calendar.date(byAdding: .day, value: -1, to: checkDate)!
        }

        while true {
            let hasSession = sessions.contains { calendar.isDate($0.date, inSameDayAs: checkDate) }
            if hasSession {
                streak += 1
                checkDate = calendar.date(byAdding: .day, value: -1, to: checkDate)!
            } else {
                break
            }
        }

        return streak
    }
}

@main
struct VoxLiftWidgetBundle: WidgetBundle {
    var body: some Widget {
        VoxLiftSmallWidget()
        VoxLiftMediumWidget()
    }
}

struct VoxLiftSmallWidget: Widget {
    let kind = "VoxLiftSmallWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: VoxLiftWidgetProvider()) { entry in
            SmallWidgetView(entry: entry)
                .containerBackground(Color.backgroundPrimary, for: .widget)
        }
        .configurationDisplayName("VoxLift")
        .description("Days since last workout and your streak.")
        .supportedFamilies([.systemSmall])
    }
}

struct VoxLiftMediumWidget: Widget {
    let kind = "VoxLiftMediumWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: VoxLiftWidgetProvider()) { entry in
            MediumWidgetView(entry: entry)
                .containerBackground(Color.backgroundPrimary, for: .widget)
        }
        .configurationDisplayName("VoxLift Session")
        .description("Today's workout at a glance.")
        .supportedFamilies([.systemMedium])
    }
}
