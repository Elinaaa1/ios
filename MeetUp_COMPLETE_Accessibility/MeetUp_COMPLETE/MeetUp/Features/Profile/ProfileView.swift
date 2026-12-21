import SwiftUI

// MARK: - PROFIL / STATYSTYKI
struct ProfileView: View {
    @EnvironmentObject private var store: EventStore
    // MARK: - Christmas Surprise
    @State private var showGift = false
    @State private var wish = ""

    private let wishes = [
        "2027 will be your lucky year!",
        "A new friendship is waiting for you!",
        "More parties, less stress!",
        "Your next adventure is closer than you think!",
        "Someone will surprise you soon!",
        "You will pass all your exams!",
        "New year, new memories!",
        "Your dreams will come true!"
    ]
    
    @State private var falling = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    
    
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.colorSchemeContrast) private var contrast
    @Environment(\.locale) private var locale
    @ScaledMetric(relativeTo: .title) private var badgeSize: CGFloat = 88

    // Ciemniejsze odcienie dla tekstu na białych kartach tylko w profilu.
    private let pinkText = Color(red: 0.72, green: 0.10, blue: 0.40)
    private let turquoiseText = Color(red: 0.02, green: 0.45, blue: 0.45)
    private let lavenderText = Color(red: 0.48, green: 0.31, blue: 0.76)

    private var stats: ProfileStatistics {
        ProfileStatistics(meetings: store.meetings, upcoming: store.upcomingMeetings)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    profileHeader
                    
                    Button {
                        wish = wishes.randomElement() ?? "Happy New Year!"
                        showGift = true
                    } label: {
                        Label("Christmas Surprise", systemImage: "gift.fill")
                            .font(.headline)
                            .foregroundStyle(AppTheme.textPrimary)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                AppTheme.softGradient,
                                in: RoundedRectangle(cornerRadius: 20)
                            )
                    }
                    .accessibilityLabel("Christmas Surprise")
                    .accessibilityHint("Opens a random New Year prediction")
                    .alert("🎄 Your Christmas Gift", isPresented: $showGift) {
                        Button("Thank you!") { }
                    } message: {
                        Text(wish)
                    }
                    
                    overview
                    showcaseLink
                    
                    Text("Data is stored on this device. Cloud accounts are not enabled.")
                        .font(.caption)
                        .foregroundStyle(contrast == .increased ? AppTheme.textPrimary : AppTheme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding()
            }
            .background(AppTheme.background.ignoresSafeArea())
            .overlay {
                if !reduceMotion {
                    GeometryReader { geo in
                        ForEach(0..<20, id: \.self) { i in
                            Image(systemName: "snowflake")
                                .foregroundStyle(
                                    i % 2 == 0 ? AppTheme.pink : AppTheme.lavender
                                )
                                .opacity(0.35)
                                .position(
                                    x: geo.size.width * CGFloat((i * 37) % 100) / 100,
                                    y: falling ? geo.size.height + 20 : -20
                                )
                                .animation(
                                    .linear(duration: Double(5 + i % 5))
                                    .repeatForever(autoreverses: false)
                                    .delay(Double(i) * 0.3),
                                    value: falling
                                )
                        }
                    }
                    .clipped()
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)
                    .onAppear {
                        falling = true
                    }
                    .onDisappear {
                        falling = false
                    }
                }
            }
            
            .navigationTitle("Profile")
        }
    }

    private var profileHeader: some View {
        // Ograniczamy tylko rozmiar ozdoby. Tekst skaluje się bez limitu.
        let diameter = min(badgeSize, 120)
        return VStack(spacing: 10) {
            Image(systemName: "sparkles.rectangle.stack.fill")
                .font(.system(size: diameter * 42 / 88))
                .foregroundStyle(.white)
                .frame(width: diameter, height: diameter)
                .background(AppTheme.mainGradient, in: Circle())
                .accessibilityHidden(true)

            Text("My MeetUp era ✨")
                .font(.title.bold())
                .accessibilityLabel("My MeetUp era")
                .accessibilityAddTraits(.isHeader)

            Text("Local demo profile")
                .font(.subheadline)
        }
        .multilineTextAlignment(.center)
        .foregroundStyle(AppTheme.textPrimary)
        .frame(maxWidth: .infinity)
        .padding(dynamicTypeSize.isAccessibilitySize ? 12 : 24)
        .background(AppTheme.softGradient, in: RoundedRectangle(cornerRadius: 26))
    }

    private var overview: some View {
        let data = stats
        let currency = FloatingPointFormatStyle<Double>.Currency(code: "PLN", locale: locale)

        return DSInfoCard {
            Text("Your overview")
                .font(.title3.bold())
                .foregroundStyle(AppTheme.textPrimary)
                .accessibilityAddTraits(.isHeader)

            DSStatRow(title: "Events", value: "\(data.events)", symbol: "calendar",
                      valueTint: pinkText)
            Divider()
            DSStatRow(title: "Friends", value: "\(store.friends.count)", symbol: "person.2.fill",
                      tint: AppTheme.turquoise, valueTint: turquoiseText)
            Divider()
            DSStatRow(title: "Upcoming", value: "\(data.upcoming)", symbol: "clock.fill",
                      tint: AppTheme.lavender, valueTint: lavenderText, spokenTitle: "Upcoming events")
            Divider()
            DSStatRow(title: "Completed tasks", value: "\(data.completedTasks)", symbol: "checkmark.circle.fill",
                      tint: AppTheme.turquoise, valueTint: turquoiseText)
            Divider()
            // Na ekranie krótki zapis, dla VoiceOver pełna nazwa waluty.
            DSStatRow(
                title: "Recorded expenses",
                value: data.totalExpenses.formatted(currency),
                symbol: "wallet.pass.fill",
                valueTint: pinkText,
                spokenValue: data.totalExpenses.formatted(currency.presentation(.fullName))
            )
        }
    }

    private var showcaseLink: some View {
        let layout = dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 8))
            : AnyLayout(HStackLayout(spacing: 8))

        // Cała karta reaguje na dotyk. NavigationLink zachowuje systemową rolę.
        return NavigationLink {
            DesignSystemShowcase()
        } label: {
            DSInfoCard {
                layout {
                    Image(systemName: "paintpalette.fill")
                        .accessibilityHidden(true)
                    Text("View Design System showcase")
                        .fixedSize(horizontal: false, vertical: true)
                }
                .font(.headline)
                .foregroundStyle(contrast == .increased ? AppTheme.textPrimary : pinkText)
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityHint("Shows examples of the app’s interface components.")
    }
}
