import SwiftUI

// MARK: - SEKCJA ANKIET POWIAZANYCH ZE SPOTKANIEM
// Lista otwiera ekran glosowania; formularz tworzenia jest osobnym widokiem.
struct EventPollsSection: View {
    let meeting: Meeting
    @Binding var showingPollEditor: Bool

    var body: some View {
        Section("Polls") {
            if meeting.polls.isEmpty {
                Text("No polls yet. Ask friends to pick a date or place!")
                    .foregroundStyle(.secondary)
            }
            ForEach(meeting.polls) { poll in
                NavigationLink {
                    PollDetailView(meetingID: meeting.id, pollID: poll.id)
                } label: {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(poll.question).font(.headline)
                        Text("\(poll.kind.rawValue) • \(poll.votes.count) votes")
                            .font(.caption).foregroundStyle(.secondary)
                    }
                }
            }
            Button {
                showingPollEditor = true
            } label: {
                Label("Create poll", systemImage: "plus.circle.fill")
                    .foregroundStyle(AppTheme.pink)
            }
        }
    }
}
