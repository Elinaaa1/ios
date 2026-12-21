import SwiftUI

// MARK: - DESIGN SYSTEM / KARTA INFORMACYJNA
// Uniwersalny kontener przyjmujacy dowolna zawartosc SwiftUI.
struct DSInfoCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            content
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .slayCard()
    }
}
