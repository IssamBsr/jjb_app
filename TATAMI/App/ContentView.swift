import SwiftUI

/// Coque de navigation principale de TATAMI : onglets minimalistes Apple (Programme, Progression, Studio Rapide).
public struct ContentView: View {
    @State private var curriculum = CurriculumViewModel()
    @State private var selectedTab: Tab = .explore

    enum Tab: Hashable {
        case explore
        case progression
        case quickStudio
    }

    public init() {}

    public var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                ExploreCurriculumView(curriculum: curriculum)
            }
            .tabItem {
                Label("Programme", systemImage: "square.grid.2x2.fill")
            }
            .tag(Tab.explore)

            NavigationStack {
                BeltProgressionView(curriculum: curriculum)
            }
            .tabItem {
                Label("Ceintures", systemImage: "chart.line.uptrend.xyaxis")
            }
            .tag(Tab.progression)

            NavigationStack {
                let featured = curriculum.recommendedNextTechnique
                TechniqueStudioView(
                    technique: featured,
                    isMastered: curriculum.isMastered(featured),
                    onToggleMastered: { curriculum.toggleMastered(featured) }
                )
            }
            .tabItem {
                Label("Studio 3D", systemImage: "view.3d")
            }
            .tag(Tab.quickStudio)
        }
        .tint(TatamiTheme.accentPrimary)
        .preferredColorScheme(.dark)
    }
}
