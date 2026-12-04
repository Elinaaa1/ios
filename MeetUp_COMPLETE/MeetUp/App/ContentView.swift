import SwiftUI

// MARK: - GLOWNA NAWIGACJA (5 MODULOW)
// Wszystkie widoki otrzymuja kolor akcentu z DesignSystem.
struct ContentView: View {
    @EnvironmentObject private var toast: ToastManager
    var body: some View {
        TabView {
            HomeView().tabItem { Label("Home", systemImage: "house.fill") }
            EventsView().tabItem { Label("Events", systemImage: "heart.text.square.fill") }
            CalendarView().tabItem { Label("Calendar", systemImage: "calendar") }
            FriendsView().tabItem { Label("Friends", systemImage: "person.2.fill") }
            ProfileView().tabItem { Label("Profile", systemImage: "sparkles") }
        }
        .tint(AppTheme.pink)
        // MARK: - GLOBALNA WARSTWA KOMUNIKATOW
        .overlay(alignment: .top) {
            if let message = toast.current {
                SlayToast(message: message)
                    .padding(.top, 8)
                    .transition(.move(edge: .top).combined(with: .opacity))
                    .onTapGesture { toast.dismiss() }
                    .zIndex(1)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: toast.current?.id)
    }
}
