import SwiftUI

struct HistoryScreen: View {
    @Environment(SessionManager.self) private var sessionManager
    @Environment(StoreKitManager.self) private var storeKitManager
    @State private var viewModel = HistoryViewModel()

    private let freeHistoryDays = 7

    var body: some View {
        NavigationStack {
            Group {
                let allSessions = sessionManager.allSessions()
                if allSessions.isEmpty {
                    EmptyStateView(
                        icon: AppIcon.history,
                        title: "No workouts yet",
                        message: "Your completed sessions will appear here."
                    )
                } else {
                    sessionList(allSessions)
                }
            }
            .navigationTitle("History")
            .searchable(text: $viewModel.searchText, prompt: "Search exercises")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Button("All") {
                            viewModel.selectedMuscleGroup = nil
                        }
                        ForEach(viewModel.muscleGroups, id: \.self) { group in
                            Button(group.capitalized) {
                                viewModel.selectedMuscleGroup = group
                            }
                        }
                    } label: {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                            .foregroundStyle(viewModel.selectedMuscleGroup != nil ? Color.brandPrimary : Color.textSecondary)
                    }
                    .accessibilityLabel(viewModel.selectedMuscleGroup != nil ? "Filter: \(viewModel.selectedMuscleGroup!.capitalized)" : "Filter by muscle group")
                    .accessibilityHint("Opens muscle group filter menu")
                }
            }
        }
    }

    private func sessionList(_ sessions: [WorkoutSession]) -> some View {
        let groups = viewModel.groupedSessions(from: sessions)

        return ScrollView {
            LazyVStack(alignment: .leading, spacing: Spacing.xl) {
                ForEach(groups) { group in
                    Section {
                        ForEach(group.sessions) { session in
                            let isGated = !storeKitManager.isPro && isOlderThanFreeTier(session.date)

                            if isGated {
                                NavigationLink {
                                    PaywallView()
                                } label: {
                                    SessionSummaryCard(
                                        date: session.date,
                                        muscleGroup: session.muscleGroup,
                                        exerciseCount: session.exercises.count,
                                        totalSets: session.totalSets,
                                        duration: session.duration,
                                        onTap: {}
                                    )
                                    .opacity(0.5)
                                    .accessibilityHint("Requires Pro subscription. Double tap to view upgrade options")
                                }
                                .buttonStyle(.plain)
                            } else {
                                NavigationLink {
                                    SessionDetailView(session: session)
                                } label: {
                                    SessionSummaryCard(
                                        date: session.date,
                                        muscleGroup: session.muscleGroup,
                                        exerciseCount: session.exercises.count,
                                        totalSets: session.totalSets,
                                        duration: session.duration,
                                        onTap: {}
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    } header: {
                        Text(group.label)
                            .font(AppFont.overline)
                            .foregroundStyle(Color.textTertiary)
                            .textCase(.uppercase)
                    }
                }
            }
            .padding(.horizontal, Spacing.lg)
            .padding(.top, Spacing.md)
        }
    }

    private func isOlderThanFreeTier(_ date: Date) -> Bool {
        let cutoff = Calendar.current.date(byAdding: .day, value: -freeHistoryDays, to: Date()) ?? Date()
        return date < cutoff
    }
}
