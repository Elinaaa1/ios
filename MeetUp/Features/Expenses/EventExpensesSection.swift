
import SwiftUI

// MARK: - WIDOK WYDATKOW WYDARZENIA
// Odpowiada tylko za wyswietlanie wydatkow
// oraz przekazywanie akcji do EventStore.

struct EventExpensesSection: View {

    @EnvironmentObject private var store: EventStore

    let meeting: Meeting

    @Binding var showingExpenseForm: Bool

    var body: some View {

        Section("Shared expenses") {

            // MARK: - LISTA WYDATKOW

            ForEach(meeting.expenses) { expense in

                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(expense.title)
                            .font(.subheadline.weight(.medium))

                        Text("Paid by: \(expense.paidBy)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    Text(
                        expense.amount,
                        format: .currency(code: "PLN")
                    )
                }
            }
            .onDelete(perform: deleteExpenses)

            // MARK: - PODSUMOWANIE KOSZTOW

            LabeledContent(
                "Total",
                value: ExpenseCalculator.total(for: meeting)
                    .formatted(.currency(code: "PLN"))
            )

            LabeledContent(
                "Per person (including you)",
                value: ExpenseCalculator.share(for: meeting)
                    .formatted(.currency(code: "PLN"))
            )

            // MARK: - DODAWANIE WYDATKU

            Button {
                showingExpenseForm = true
            } label: {
                Label(
                    "Add expense",
                    systemImage: "plus.circle.fill"
                )
            }
        }
    }

    // MARK: - USUWANIE WYDATKOW

    private func deleteExpenses(at offsets: IndexSet) {
        var updated = meeting
        updated.expenses.remove(atOffsets: offsets)
        store.update(updated)
    }
}
