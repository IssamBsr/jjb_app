import SwiftUI

/// Vue de progression structurée par grade (Ceinture Blanche → Ceinture Noire)
/// permettant de suivre son avancement technique pas à pas.
public struct BeltProgressionView: View {
    @Bindable public var curriculum: CurriculumViewModel

    public init(curriculum: CurriculumViewModel) {
        self.curriculum = curriculum
    }

    public var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                ForEach(BeltRank.allCases) { belt in
                    let techs = CurriculumRepository.techniques(for: belt)
                    let progress = curriculum.masteryProgress(for: belt)

                    VStack(alignment: .leading, spacing: 14) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                BeltRankBadge(belt: belt)
                                Text(belt.subtitle)
                                    .font(TatamiTheme.bodyText)
                                    .foregroundStyle(.white.opacity(0.68))
                            }
                            Spacer()
                            MasteryRingView(
                                progress: progress,
                                accentColor: belt == .black ? TatamiTheme.accentPrimary : belt.color,
                                size: 54,
                                lineWidth: 5
                            )
                        }

                        Divider().overlay(Color.white.opacity(0.08))

                        ForEach(techs) { tech in
                            NavigationLink {
                                TechniqueStudioView(
                                    technique: tech,
                                    isMastered: curriculum.isMastered(tech),
                                    onToggleMastered: { curriculum.toggleMastered(tech) }
                                )
                            } label: {
                                HStack(spacing: 12) {
                                    Image(systemName: curriculum.isMastered(tech) ? "checkmark.circle.fill" : "circle")
                                        .foregroundStyle(curriculum.isMastered(tech) ? TatamiTheme.biomechGrip : .white.opacity(0.35))
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(tech.name)
                                            .font(.system(size: 14, weight: .semibold))
                                            .foregroundStyle(.white)
                                        Text("\(tech.category.rawValue) · \(tech.discipline.label) · Difficulté \(tech.difficulty)/10")
                                            .font(.system(size: 12))
                                            .foregroundStyle(.white.opacity(0.55))
                                    }
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 12, weight: .semibold))
                                        .foregroundStyle(.white.opacity(0.35))
                                }
                                .padding(.vertical, 4)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(18)
                    .tatamiLiquidGlass(cornerRadius: TatamiTheme.radiusLarge)
                }
            }
            .padding(18)
        }
        .background(TatamiTheme.studioBackground.ignoresSafeArea())
        .navigationTitle("Progression")
    }
}
