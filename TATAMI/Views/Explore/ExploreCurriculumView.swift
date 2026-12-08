import SwiftUI

/// Écran d'exploration principal au design Apple Spatial / Liquid Glass.
/// Propose la prochaine technique recommandée, un sélecteur Gi / No-Gi, les filtres par ceinture
/// (Blanche → Noire) et la liste complète ordonnée de la plus simple à la plus complexe.
public struct ExploreCurriculumView: View {
    @Bindable public var curriculum: CurriculumViewModel

    public init(curriculum: CurriculumViewModel) {
        self.curriculum = curriculum
    }

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                headerHero
                nextStepCard
                filterSection
                techniquesList
            }
            .padding(.horizontal, 18)
            .padding(.top, 12)
            .padding(.bottom, 32)
        }
        .background(TatamiTheme.studioBackground.ignoresSafeArea())
        .searchable(text: $curriculum.searchQuery, prompt: "Rechercher Armbar, Berimbolo, Garde...")
        .navigationTitle("TATAMI")
        .navigationBarTitleDisplayMode(.large)
    }

    // MARK: - En-tête & Maîtrise Globale
    private var headerHero: some View {
        HStack(spacing: 16) {
            VStack(alignment: .leading, spacing: 6) {
                Text("STUDIO JJB 3D")
                    .font(TatamiTheme.captionMono)
                    .foregroundStyle(TatamiTheme.accentPrimary)
                    .tracking(1.4)
                Text("De la Ceinture Blanche à la Ceinture Noire")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                Text("Explorez chaque mouvement à 360°, ralenti image par image et repères biomécaniques.")
                    .font(TatamiTheme.bodyText)
                    .foregroundStyle(.white.opacity(0.68))
            }

            Spacer(minLength: 8)

            MasteryRingView(
                progress: curriculum.overallMasteryProgress,
                accentColor: TatamiTheme.accentPrimary,
                size: 68,
                lineWidth: 6.5
            )
        }
        .padding(20)
        .tatamiLiquidGlass(cornerRadius: TatamiTheme.radiusLarge)
    }

    // MARK: - Prochaine Technique Recommandée
    private var nextStepCard: some View {
        let nextTech = curriculum.recommendedNextTechnique
        return NavigationLink {
            TechniqueStudioView(
                technique: nextTech,
                isMastered: curriculum.isMastered(nextTech),
                onToggleMastered: { curriculum.toggleMastered(nextTech) }
            )
        } label: {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Label("PROCHAINE ÉTAPE RECOMMANDÉE", systemImage: "sparkles")
                        .font(TatamiTheme.captionMono)
                        .foregroundStyle(TatamiTheme.biomechGrip)
                    Spacer()
                    BeltRankBadge(belt: nextTech.belt, compact: true)
                }

                Text(nextTech.name)
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)

                Text(nextTech.summary)
                    .font(TatamiTheme.bodyText)
                    .foregroundStyle(.white.opacity(0.75))
                    .lineLimit(2)

                HStack {
                    DifficultyMeter(level: nextTech.difficulty)
                    Spacer()
                    HStack(spacing: 6) {
                        Image(systemName: "view.3d")
                        Text("Ouvrir le Studio 3D")
                    }
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundStyle(.black)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(Capsule().fill(TatamiTheme.accentSecondary))
                }
            }
            .padding(18)
            .tatamiLiquidGlass(cornerRadius: TatamiTheme.radiusLarge, prominence: 1.25)
        }
        .buttonStyle(.plain)
    }

    // MARK: - Filtres Discipline & Ceintures
    private var filterSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            DisciplinePicker(selection: $curriculum.selectedDiscipline)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    SpatialPillButton(
                        title: "Toutes",
                        systemImage: "square.grid.2x2",
                        isSelected: curriculum.selectedBelt == nil
                    ) {
                        curriculum.selectedBelt = nil
                    }

                    ForEach(BeltRank.allCases) { belt in
                        let selected = curriculum.selectedBelt == belt
                        Button {
                            withAnimation(TatamiTheme.springSnappy) {
                                curriculum.selectedBelt = selected ? nil : belt
                            }
                        } label: {
                            BeltRankBadge(belt: belt, compact: true)
                                .overlay(
                                    Capsule()
                                        .strokeBorder(
                                            selected ? TatamiTheme.accentPrimary : Color.clear,
                                            lineWidth: 1.5
                                        )
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.vertical, 2)
            }
        }
    }

    // MARK: - Catalogue Progressif
    private var techniquesList: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Programme Progressif")
                    .font(TatamiTheme.sectionTitle)
                    .foregroundStyle(.white)
                Spacer()
                Text("\(curriculum.filteredTechniques.count) techniques")
                    .font(TatamiTheme.captionMono)
                    .foregroundStyle(.white.opacity(0.55))
            }

            LazyVStack(spacing: 12) {
                ForEach(curriculum.filteredTechniques) { technique in
                    NavigationLink {
                        TechniqueStudioView(
                            technique: technique,
                            isMastered: curriculum.isMastered(technique),
                            onToggleMastered: { curriculum.toggleMastered(technique) }
                        )
                    } label: {
                        techniqueRow(technique)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private func techniqueRow(_ technique: Technique) -> some View {
        HStack(spacing: 14) {
            // Indicateur de catégorie + statut de maîtrise
            ZStack {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(technique.belt.color.opacity(technique.belt == .black ? 0.55 : 0.18))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .strokeBorder(technique.belt.color.opacity(0.45), lineWidth: 0.8)
                    )
                    .frame(width: 50, height: 50)

                Image(systemName: curriculum.isMastered(technique) ? "checkmark.seal.fill" : technique.category.sfSymbol)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(curriculum.isMastered(technique) ? TatamiTheme.biomechGrip : .white)
            }

            VStack(alignment: .leading, spacing: 5) {
                HStack(spacing: 8) {
                    Text(technique.name)
                        .font(TatamiTheme.cardTitle)
                        .foregroundStyle(.white)
                        .lineLimit(1)
                    Spacer()
                    Text(technique.discipline.label)
                        .font(TatamiTheme.microLabel)
                        .foregroundStyle(TatamiTheme.accentPrimary)
                }

                Text("\(technique.startingPosition) → \(technique.endingPosition)")
                    .font(.system(size: 12.5))
                    .foregroundStyle(.white.opacity(0.62))
                    .lineLimit(1)

                HStack {
                    BeltRankBadge(belt: technique.belt, compact: true)
                    Spacer()
                    DifficultyMeter(level: technique.difficulty)
                }
            }
        }
        .padding(14)
        .tatamiLiquidGlass(cornerRadius: TatamiTheme.radiusMedium)
    }
}
