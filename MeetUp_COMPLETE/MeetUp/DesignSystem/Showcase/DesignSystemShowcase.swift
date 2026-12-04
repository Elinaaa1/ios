import SwiftUI

// MARK: - DESIGN SYSTEM / EKRAN POKAZOWY DLA PROWADZACEGO
// Przykladowe wartosci, bez modyfikowania zapisanych wydarzen.
struct DesignSystemShowcase: View {
    @EnvironmentObject private var toast: ToastManager
    @State private var testVotes = 3

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("MeetUp UI Kit")
                    .font(.largeTitle.bold())
                    .foregroundStyle(AppTheme.textPrimary)
                Text("Reusable Design System components")
                    .foregroundStyle(AppTheme.textSecondary)

                Text("1. Empty state").font(.title3.bold())
                EmptyStateView(
                    title: "No events yet!",
                    message: "Create a first meeting with your friends.",
                    symbol: "calendar.badge.plus"
                )

                Text("2. Statistics rows").font(.title3.bold())
                DSInfoCard {
                    DSStatRow(title: "Events", value: "12", symbol: "calendar", tint: AppTheme.pink)
                    Divider()
                    DSStatRow(title: "Friends", value: "8", symbol: "person.2.fill", tint: AppTheme.turquoise)
                }

                Text("3. Expense summary").font(.title3.bold())
                ExpenseSummaryCard(total: 240, perPerson: 60, participantCount: 4)

                Text("4. Voting results").font(.title3.bold())
                VotingResultBar(title: "Cafe", votes: testVotes, percentage: testVotes * 10,
                                isWinner: true, color: AppTheme.pink)
                VotingResultBar(title: "Cinema", votes: 2, percentage: 20,
                                color: AppTheme.turquoise)
                Button("Update example result") {
                    testVotes = testVotes == 3 ? 5 : 3
                }
                .buttonStyle(.borderedProminent)

                Text("5. In-app messages").font(.title3.bold())
                HStack {
                    Button("Success") { toast.show("Saved!", details: "Your event is ready.") }
                    Button("Error") { toast.show("Error", details: "Please try again.", kind: .error) }
                    Button("Info") { toast.show("Info", details: "This is a demo.", kind: .info) }
                }
                .buttonStyle(.bordered)
            }
            .padding()
        }
        .background(AppTheme.background.ignoresSafeArea())
        .navigationTitle("Design System")
    }
}
