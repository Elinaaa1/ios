
import SwiftUI

// MARK: - DESIGN SYSTEM / WIERSZ STATYSTYKI
// Parametry decyduja o opisie, ikonie, kolorze i wartosci.

struct DSStatRow: View {

    let title: String
    let value: String
    let symbol: String
    var tint: Color = AppTheme.pink

    // MARK: - A11Y / NOWE
    // Odczytywanie systemowego rozmiaru tekstu.
    @Environment(\.dynamicTypeSize)
    private var dynamicTypeSize

    // Skalowanie rozmiaru ikony.
    @ScaledMetric(relativeTo: .body)
    private var iconSize: CGFloat = 42

    var body: some View {

        // MARK: - A11Y / NOWE
        // Zmiana ukladu przy duzym rozmiarze tekstu.

        let layout = dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 8))
            : AnyLayout(HStackLayout(spacing: 12))

        layout {

            // Oryginalna kolorowa ikona.
            Image(systemName: symbol)
                .font(.headline)
                .foregroundStyle(tint)
                .frame(width: iconSize, height: iconSize)
                .background(
                    tint.opacity(0.13),
                    in: RoundedRectangle(cornerRadius: 13)
                )
                // A11Y - ikona dekoracyjna.
                .accessibilityHidden(true)

            Text(title)
                // A11Y - Dynamic Type.
                .font(.body)
                .foregroundStyle(AppTheme.textPrimary)

            // Odstep tylko w ukladzie poziomym.
            if !dynamicTypeSize.isAccessibilitySize {
                Spacer(minLength: 8)
            }

            Text(value)
                .font(.headline)
                .foregroundStyle(tint)

                // A11Y - tekst nie jest zmniejszany
                // ani ograniczany do jednej linii.
                .fixedSize(horizontal: false, vertical: true)
        }

        // MARK: - A11Y / VOICEOVER
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(title)
        .accessibilityValue(value)
    }
}
