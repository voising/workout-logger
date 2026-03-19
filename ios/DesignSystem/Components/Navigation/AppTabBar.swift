import SwiftUI

enum AppTab: String, CaseIterable {
    case home
    case stats
    case history
    case settings

    var title: String {
        switch self {
        case .home: "Workout"
        case .stats: "Stats"
        case .history: "History"
        case .settings: "Settings"
        }
    }

    var icon: String {
        switch self {
        case .home: AppIcon.dumbbell
        case .stats: "chart.bar.fill"
        case .history: AppIcon.history
        case .settings: AppIcon.settings
        }
    }
}

struct AppTabView<Content: View>: View {
    @Binding var selection: AppTab
    let content: Content

    init(selection: Binding<AppTab>, @ViewBuilder content: () -> Content) {
        self._selection = selection
        self.content = content()
    }

    var body: some View {
        TabView(selection: $selection) {
            content
        }
        .onChange(of: selection) { _, _ in
            AppHaptic.tick()
        }
    }
}
