import SwiftUI

// MARK: - EXPENSES / WYDATKI WYDARZENIA
// Sekcja wyswietla komponent DS, a obliczenia wykonuje ExpenseCalculator.
struct EventExpensesSection: View {
    @EnvironmentObject private var store: EventStore
    let meeting: Meeting
    @Binding var showingExpenseForm: Bool

    var body: some View {
        Section("Shared expenses") {
            ExpenseSummaryCard(
                total: ExpenseCalculator.total(for: meeting.expenses),
                perPerson: ExpenseCalculator.share(for: meeting),
                participantCount: meeting.participantNames.count + 1
            )
            .listRowBackground(Color.clear)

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

            Button {
                showingExpenseForm = true
            } label: {
                Label("Add expense", systemImage: "plus.circle.fill")
                    .foregroundStyle(AppTheme.pink)
            }
        }
    }

    // MARK: - USUWANIE WYDATKOW (OPERACJA NA DANYCH)
    private func deleteExpenses(at offsets: IndexSet) {
        var updated = meeting
        updated.expenses.remove(atOffsets: offsets)
        store.update(updated)
    }
}
