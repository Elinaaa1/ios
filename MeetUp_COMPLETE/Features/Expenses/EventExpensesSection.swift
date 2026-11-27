import SwiftUI

// MARK: - SEKCJA WYDATKOW W SZCZEGOLACH WYDARZENIA
// Wyswietla dane; obliczenia wykonuje ExpenseCalculator.
struct EventExpensesSection: View {
    @EnvironmentObject private var store: EventStore
    let meeting: Meeting
    @Binding var showingExpenseForm: Bool

    var body: some View {
        Section("Shared expenses") {
            ForEach(meeting.expenses) { expense in
                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(expense.title).font(.headline)
                        Text("Paid by: \(expense.paidBy)")
                            .font(.caption).foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text(expense.amount, format: .currency(code: "PLN"))
                }
            }
            .onDelete(perform: deleteExpenses)

            LabeledContent("Total", value: ExpenseCalculator.total(for: meeting.expenses)
                .formatted(.currency(code: "PLN")))
            LabeledContent("Per person (including you)",
                           value: ExpenseCalculator.share(for: meeting)
                .formatted(.currency(code: "PLN")))

            Button {
                showingExpenseForm = true
            } label: {
                Label("Add expense", systemImage: "plus.circle.fill")
                    .foregroundStyle(AppTheme.pink)
            }
        }
    }

    // MARK: - USUNIECIE ZAPISANEGO WYDATKU
    private func deleteExpenses(at offsets: IndexSet) {
        var updated = meeting
        updated.expenses.remove(atOffsets: offsets)
        store.update(updated)
    }
}
