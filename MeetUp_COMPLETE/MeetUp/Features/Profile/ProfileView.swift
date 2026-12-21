import SwiftUI

// MARK: - PROFIL / STATYSTYKI
// Calculations are kept in ProfileStatistics. Rows/cards are in DesignSystem.
struct ProfileView: View {
    @EnvironmentObject private var store: EventStore

    private var stats: ProfileStatistics {
        ProfileStatistics(meetings: store.meetings, upcoming: store.upcomingMeetings)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    VStack(spacing: 10) {
                        Image(systemName: "sparkles.rectangle.stack.fill")
                            .font(.system(size: 42))
                            .foregroundStyle(.white)
                            .frame(width: 88, height: 88)
                            .background(AppTheme.mainGradient, in: Circle())
                        Text("My MeetUp era ✨").font(.title.bold())
                        Text("Local demo profile").font(.subheadline)
                    }
                    .foregroundStyle(AppTheme.textPrimary)
                    .frame(maxWidth: .infinity)
                    .padding(24)
                    .background(AppTheme.softGradient, in: RoundedRectangle(cornerRadius: 26))

                    DSInfoCard {
                        Text("Your overview").font(.title3.bold())
                        DSStatRow(title: "Events", value: "\(stats.events)", symbol: "calendar")
                        Divider()
                        DSStatRow(title: "Friends", value: "\(store.friends.count)", symbol: "person.2.fill", tint: AppTheme.turquoise)
                        Divider()
                        DSStatRow(title: "Upcoming", value: "\(stats.upcoming)", symbol: "clock.fill", tint: AppTheme.lavender)
                        Divider()
                        DSStatRow(title: "Completed tasks", value: "\(stats.completedTasks)", symbol: "checkmark.circle.fill", tint: AppTheme.turquoise)
                        Divider()
                        DSStatRow(title: "Recorded expenses", value: stats.totalExpenses.formatted(.currency(code: "PLN")), symbol: "wallet.pass.fill")
                    }

                    DSInfoCard {
                        NavigationLink {
                            DesignSystemShowcase()
                        } label: {
                            Label("View Design System showcase", systemImage: "paintpalette.fill")
                                .font(.headline)
                                .foregroundStyle(AppTheme.pink)
                        }
                    }
                    Text("Data is stored on this device. Cloud accounts are not enabled.")
                        .font(.caption)
                        .foregroundStyle(AppTheme.textSecondary)
                }
                .padding()
            }
            .background(AppTheme.background.ignoresSafeArea())
            .navigationTitle("Profile")
        }
    }
}
