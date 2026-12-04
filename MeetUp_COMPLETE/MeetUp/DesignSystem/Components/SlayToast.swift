import SwiftUI

// MARK: - DESIGN SYSTEM / WYSWIETLANIE TOAST
// Wyswietla komunikat; stan i czas widocznosci kontroluje ToastManager.
struct SlayToast: View {
    let message: ToastMessage

    private var accent: Color {
        switch message.kind {
        case .success: return AppTheme.turquoise
        case .error: return AppTheme.pink
        case .info: return AppTheme.lavender
        }
    }

    private var symbol: String {
        switch message.kind {
        case .success: return "checkmark.circle.fill"
        case .error: return "exclamationmark.triangle.fill"
        case .info: return "info.circle.fill"
        }
    }

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: symbol)
                .font(.title2)
                .foregroundStyle(accent)
            VStack(alignment: .leading, spacing: 3) {
                Text(message.title).font(.headline)
                if !message.details.isEmpty {
                    Text(message.details).font(.caption).foregroundStyle(.secondary)
                }
            }
            Spacer(minLength: 4)
        }
        .padding(15)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 18))
        .overlay { RoundedRectangle(cornerRadius: 18).stroke(accent.opacity(0.6), lineWidth: 1) }
        .shadow(color: accent.opacity(0.16), radius: 12, y: 5)
        .padding(.horizontal, 15)
        .accessibilityElement(children: .combine)
    }
}
