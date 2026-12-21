import SwiftUI

// MARK: - SZCZEGOLY WYDARZENIA
// Ten widok zarzadza nawigacja. Sekcje zadan, glosowan i wydatkow
// znajduja sie we wlasnych plikach, aby SwiftUI mogl szybciej kompilowac body.
struct EventDetailView: View {
    @EnvironmentObject private var store: EventStore
    @Environment(\.dismiss) private var dismiss
    let meetingID: UUID
    @State private var showingEdit = false
    @State private var showingExpenseForm = false
    @State private var showingPollEditor = false

    private var meeting: Meeting? {
        store.meetings.first { $0.id == meetingID }
    }

    var body: some View {
        Group {
            if let meeting {
                eventContent(meeting)
            } else {
                ContentUnavailableView("Event not found", systemImage: "calendar.badge.exclamationmark")
            }
        }
    }

    // MARK: - GLOWNA LISTA SEKCJI
    private func eventContent(_ meeting: Meeting) -> some View {
        List {
            eventHeader(meeting)
            eventInformation(meeting)
            eventParticipants(meeting)
            EventTasksSection(meeting: meeting)
            EventPollsSection(meeting: meeting, showingPollEditor: $showingPollEditor)
            EventExpensesSection(meeting: meeting, showingExpenseForm: $showingExpenseForm)
            Section {
                Button("Delete event", role: .destructive) {
                    store.delete(meetingID)
                    dismiss()
                }
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppTheme.background.ignoresSafeArea())
        .navigationTitle(meeting.title)
        .tint(AppTheme.pink)
        .toolbar { Button("Edit") { showingEdit = true } }
        .sheet(isPresented: $showingEdit) { EventEditorView(existing: meeting) }
        .sheet(isPresented: $showingPollEditor) { PollEditorView(meetingID: meetingID) }
        .sheet(isPresented: $showingExpenseForm) { ExpenseEditorView(meetingID: meetingID) }
    }

    // MARK: - KOLOROWY NAGLOWEK
    private func eventHeader(_ meeting: Meeting) -> some View {
        Section {
            HStack(spacing: 16) {
                Image(systemName: meeting.category.symbol)
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                    .frame(width: 60, height: 60)
                    .background(AppTheme.mainGradient, in: RoundedRectangle(cornerRadius: 18))
                VStack(alignment: .leading, spacing: 5) {
                    Text(meeting.title).font(.title2.bold())
                    Text(meeting.status.rawValue).font(.subheadline)
                }
                Spacer()
            }
            .foregroundStyle(AppTheme.textPrimary)
            .padding(8)
            .listRowBackground(AppTheme.softGradient)
        }
    }

    // MARK: - INFORMACJE O SPOTKANIU
    private func eventInformation(_ meeting: Meeting) -> some View {
        Section("Details") {
            Label(meeting.category.rawValue, systemImage: meeting.category.symbol)
            Label(meeting.date.formatted(date: .abbreviated, time: .shortened), systemImage: "clock")
            Label(meeting.status.rawValue, systemImage: meeting.status.symbol)
            if meeting.reminder != .none {
                Label(meeting.reminder.title, systemImage: "bell")
            }
            if !meeting.location.isEmpty {
                Label(meeting.location, systemImage: "mappin")
            }
            if !meeting.details.isEmpty { Text(meeting.details) }
        }
    }

    // MARK: - UCZESTNICY
    private func eventParticipants(_ meeting: Meeting) -> some View {
        Section("Participants") {
            if meeting.participantNames.isEmpty {
                Text("No participants selected").foregroundStyle(.secondary)
            } else {
                ForEach(meeting.participantNames, id: \.self) { name in
                    Label(name, systemImage: "person.fill")
                }
            }
        }
    }
}
