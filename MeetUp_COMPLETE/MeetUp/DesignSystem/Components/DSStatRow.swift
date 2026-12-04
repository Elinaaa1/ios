import SwiftUI

// MARK: - DESIGN SYSTEM / WIERSZ STATYSTYKI
// Parametry decyduja o opisie, ikonie, kolorze i wartosci.
struct DSStatRow: View {
    let title: String
    let value: String
    let symbol: String
    var tint: Color = AppTheme.pink

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: symbol)
                .font(.headline)
                .foregroundStyle(tint)
                .frame(width: 42, height: 42)
                .background(tint.opacity(0.13), in: RoundedRectangle(cornerRadius: 13))
            Text(title)
                .foregroundStyle(AppTheme.textPrimary)
            Spacer(minLength: 8)
            Text(value)
                .font(.headline)
                .foregroundStyle(tint)
                .lineLimit(1)
                .minimumScaleFactor(0.75)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(title)
        .accessibilityValue(value)
    }
}
