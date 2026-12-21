import Foundation
import Combine

// MARK: - DESIGN SYSTEM / ZARZADZANIE TOAST
// Jedna instancja przekazywana przez environmentObject do wszystkich ekranow.
@MainActor
final class ToastManager: ObservableObject {
    @Published private(set) var current: ToastMessage?
    private var hideWork: DispatchWorkItem?

    func show(_ title: String, details: String = "", kind: ToastKind = .success) {
        hideWork?.cancel()
        let message = ToastMessage(title: title, details: details, kind: kind)
        current = message

        let work = DispatchWorkItem { [weak self] in
            guard self?.current?.id == message.id else { return }
            self?.current = nil
        }
        hideWork = work
        DispatchQueue.main.asyncAfter(deadline: .now() + 3, execute: work)
    }

    func dismiss() {
        hideWork?.cancel()
        current = nil
    }
}
