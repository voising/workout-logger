import SwiftUI
import SwiftData

@main
struct VoxLiftApp: App {
    @State private var sessionManager: SessionManager
    @State private var speechService = SpeechService()
    @State private var storeKitManager = StoreKitManager()
    @State private var selectedTab: AppTab = .home
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @AppStorage("preferredWeightUnit") private var preferredWeightUnit = WeightUnit.kg.rawValue

    private let modelContainer: ModelContainer

    init() {
        let schema = Schema([WorkoutSession.self, ExerciseLog.self, SetLog.self])
        let config = ModelConfiguration(
            "VoxLift",
            schema: schema,
            groupContainer: .identifier("group.com.railssquad.voxlift")
        )

        do {
            let container = try ModelContainer(for: schema, configurations: [config])
            self.modelContainer = container
            let context = ModelContext(container)
            self._sessionManager = State(initialValue: SessionManager(modelContext: context))
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            Group {
                if hasCompletedOnboarding {
                    AppTabView(selection: $selectedTab) {
                        HomeScreen()
                            .tag(AppTab.home)
                        StatsScreen()
                            .tag(AppTab.stats)
                        HistoryScreen()
                            .tag(AppTab.history)
                        SettingsScreen()
                            .tag(AppTab.settings)
                    }
                } else {
                    OnboardingView {
                        hasCompletedOnboarding = true
                    }
                }
            }
            .environment(sessionManager)
            .environment(speechService)
            .environment(storeKitManager)
            .modelContainer(modelContainer)
        }
    }
}
