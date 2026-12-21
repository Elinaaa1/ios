import SwiftUI

// MARK: - DESIGN SYSTEM / WIERSZ STATYSTYKI
struct DSStatRow: View {
    let title: String
    let value: String
    let symbol: String
    var tint: Color = AppTheme.pink
    // Osobny odcień tekstu pozwala zachować oryginalny kolor ikony.
    var valueTint: Color? = nil
    var spokenTitle: String? = nil
    var spokenValue: String? = nil

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.colorSchemeContrast) private var contrast
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @ScaledMetric(relativeTo: .body) private var iconSize: CGFloat = 42

    var body: some View {
        Group {
            if dynamicTypeSize.isAccessibilitySize {
                row(vertical: true)
            } else {
                // Długa kwota może wymagać dwóch wierszy nawet przy zwykłej czcionce.
                ViewThatFits(in: .horizontal) {
                    row(vertical: false)
                    row(vertical: true)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        // VoiceOver czyta nazwę i wartość razem, niezależnie od układu.
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(spokenTitle ?? title))
        .accessibilityValue(Text(spokenValue ?? value))
    }

    private func row(vertical: Bool) -> some View {
        let layout = vertical
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 8))
            : AnyLayout(HStackLayout(spacing: 12))
        let strongContrast = contrast == .increased
        let solidBackground = reduceTransparency || strongContrast
        let textColor = valueTint ?? tint

        return layout {
            Image(systemName: symbol)
                .font(.headline)
                .foregroundStyle(strongContrast ? textColor : tint)
                .frame(width: iconSize, height: iconSize)
                .background(
                    solidBackground ? AppTheme.card : tint.opacity(0.13),
                    in: RoundedRectangle(cornerRadius: 13)
                )
                .overlay {
                    if solidBackground {
                        RoundedRectangle(cornerRadius: 13)
                            .strokeBorder(textColor, lineWidth: 1.5)
                    }
                }
                .accessibilityHidden(true)

            Text(title)
                .font(.body)
                .foregroundStyle(AppTheme.textPrimary)
                .fixedSize(horizontal: !vertical, vertical: true)

            if !vertical {
                Spacer(minLength: 8)
            }

            Text(value)
                .font(.headline)
                .foregroundStyle(strongContrast ? AppTheme.textPrimary : textColor)
                .fixedSize(horizontal: !vertical, vertical: true)
        }
    }
}
