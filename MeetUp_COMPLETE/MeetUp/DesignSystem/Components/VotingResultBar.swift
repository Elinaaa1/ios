import SwiftUI

// MARK: - DESIGN SYSTEM / PASEK WYNIKU
// Procent jest obliczany w VotingService, a nie w tym widoku.
struct VotingResultBar: View {
    let title: String
    let votes: Int
    let percentage: Int
    var isWinner: Bool = false
    var isSelected: Bool = false
    var color: Color = AppTheme.turquoise

    private var safePercentage: Double {
        Double(min(100, max(0, percentage))) / 100.0
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Text(title).font(.headline)
                if isWinner {
                    Image(systemName: "crown.fill")
                        .foregroundStyle(AppTheme.pink)
                        .accessibilityLabel("Leading option")
                }
                Spacer(minLength: 4)
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(AppTheme.pink)
                }
                Text("\(votes) · \(percentage)%")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.textSecondary)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(color.opacity(0.15))
                    Capsule().fill(color)
                        .frame(width: geo.size.width * safePercentage)
                }
            }
            .frame(height: 11)
            .animation(.easeInOut(duration: 0.25), value: safePercentage)
        }
        .foregroundStyle(AppTheme.textPrimary)
        .padding(16)
        .background(AppTheme.card, in: RoundedRectangle(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .stroke(isSelected ? AppTheme.pink : color.opacity(0.22), lineWidth: isSelected ? 2 : 1)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(title)
        .accessibilityValue(
            String(Int(percentage)) + "percent"
        )
        .accessibilityHint("Voting results for this option")
    }
}
