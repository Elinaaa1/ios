import SwiftUI

// MARK: - SEKCJA ZADAN / CHECKLIST
// Widok jedynie wysyla akcje. Zmiany danych realizuje TaskService.
struct EventTasksSection: View {
    @EnvironmentObject private var store: EventStore
    let meeting: Meeting
    @State private var newTask = ""

    var body: some View {
        Section("Preparation checklist") {
            ForEach(meeting.tasks) { task in
                Button {
                    store.update(TaskService.toggling(task.id, in: meeting))
                } label: {
                    Label(task.title, systemImage: task.isDone ? "checkmark.circle.fill" : "circle")
                        .foregroundStyle(task.isDone ? .secondary : AppTheme.textPrimary)
                }
            }
            .onDelete { offsets in
                store.update(TaskService.deleting(at: offsets, from: meeting))
            }
            HStack {
                TextField("New task", text: $newTask)
                Button {
                    guard let updated = TaskService.adding(newTask, to: meeting) else { return }
                    store.update(updated)
                    newTask = ""
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .foregroundStyle(AppTheme.pink)
                }
                .disabled(newTask.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
    }
}
