import SwiftUI

// MARK: - DESIGN SYSTEM / PODSUMOWANIE WYDATKOW
// Komponent otrzymuje gotowe liczby, NIE wylicza kwot z modeli biznesowych.
struct ExpenseSummaryCard: View {
    let total: Double
    let perPerson: Double
    let participantCount: Int
    var currencyCode: String = "PLN"

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Shared expenses")
                        .font(.subheadline.weight(.semibold))
                    Text(total, format: .currency(code: currencyCode))
                        .font(.title.bold())
                        .minimumScaleFactor(0.7)
                        .lineLimit(1)
                }
                Spacer()
                Image(systemName: "wallet.pass.fill")
                    .font(.title2)
                    .frame(width: 50, height: 50)
                    .background(.white.opacity(0.6), in: Circle())
            }
            Divider()
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Per person").font(.caption)
                    Text(perPerson, format: .currency(code: currencyCode))
                        .font(.headline)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 4) {
                    Text("Participants").font(.caption)
                    Text("\(participantCount)").font(.headline)
                }
            }
        }
        .foregroundStyle(AppTheme.textPrimary)
        .padding(18)
        .background(AppTheme.softGradient, in: RoundedRectangle(cornerRadius: 22))
        .accessibilityElement(children: .combine)
    }
}
