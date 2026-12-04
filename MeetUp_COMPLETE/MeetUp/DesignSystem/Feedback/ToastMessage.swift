import Foundation

// MARK: - DESIGN SYSTEM / TYP KOMUNIKATU
// Model nie korzysta ze SwiftUI i nie zawiera logiki biznesowej.
enum ToastKind {
    case success
    case error
    case info
}

struct ToastMessage: Identifiable {
    let id = UUID()
    let title: String
    let details: String
    let kind: ToastKind
}
