import SwiftUI

// MARK: - DESIGN SYSTEM / PUSTY STAN
// Wspolny komponent dla Home, Events i Friends.
struct EmptyStateView: View {
    let title: String
    let message: String
    let symbol: String
    var buttonTitle: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: 14) {
            Image(systemName: symbol)
                .font(.system(size: 36, weight: .semibold))
                .foregroundStyle(AppTheme.pink)
                .frame(width: 78, height: 78)
                .background(AppTheme.pink.opacity(0.12), in: Circle())
            Text(title)
                .font(.title3.bold())
                .foregroundStyle(AppTheme.textPrimary)
                .multilineTextAlignment(.center)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(AppTheme.textSecondary)
                .multilineTextAlignment(.center)
            if let buttonTitle = buttonTitle, let action = action {
                Button(action: action) {
                    Label(buttonTitle, systemImage: "plus.circle.fill")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 22)
                        .padding(.vertical, 12)
                        .background(AppTheme.mainGradient, in: Capsule())
                }
                .buttonStyle(.plain)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .background(AppTheme.softGradient, in: RoundedRectangle(cornerRadius: 24))
    }
}
