import SwiftUI

/// Fiche pédagogique biomécanique en verre dépoli présentant les détails clés,
/// erreurs fréquentes, contres et enchaînements pour chaque technique.
public struct CoachingSheetView: View {
    public let technique: Technique
    public let activePhase: TechniquePhase?
    public let isMastered: Bool
    public let onToggleMastered: () -> Void
    @Environment(\.dismiss) private var dismiss

    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // En-tête technique
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            BeltRankBadge(belt: technique.belt)
                            Spacer()
                            DifficultyMeter(level: technique.difficulty)
                        }
                        Text(technique.name)
                            .font(TatamiTheme.sectionTitle)
                            .foregroundStyle(.white)
                        if let jp = technique.japaneseName {
                            Text(jp)
                                .font(TatamiTheme.captionMono)
                                .foregroundStyle(TatamiTheme.accentPrimary)
                        }
                        Text(technique.summary)
                            .font(TatamiTheme.bodyText)
                            .foregroundStyle(.white.opacity(0.82))
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(18)
                    .tatamiLiquidGlass(cornerRadius: TatamiTheme.radiusMedium)

                    // Étape active
                    if let phase = activePhase {
                        VStack(alignment: .leading, spacing: 8) {
                            Label("Phase active · \(phase.index + 1)/\(technique.phases.count) — \(phase.title)", systemImage: "scope")
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                                .foregroundStyle(TatamiTheme.biomechGrip)
                            Text(phase.instruction)
                                .font(TatamiTheme.bodyText)
                                .foregroundStyle(.white)
                            Text("Biomécanique : \(phase.biomechanicalCue)")
                                .font(.system(size: 13, weight: .medium, design: .rounded))
                                .foregroundStyle(TatamiTheme.biomechForce)
                                .padding(.top, 2)
                        }
                        .padding(16)
                        .tatamiLiquidGlass(cornerRadius: TatamiTheme.radiusMedium)
                    }

                    // Détails clés
                    coachingSection(
                        title: "Points Clés Biomécaniques",
                        icon: "checkmark.seal.fill",
                        tint: TatamiTheme.accentPrimary,
                        items: technique.keyDetails
                    )

                    // Erreurs à éviter
                    coachingSection(
                        title: "Erreurs Fréquentes à Éviter",
                        icon: "exclamationmark.triangle.fill",
                        tint: TatamiTheme.biomechForce,
                        items: technique.commonMistakes
                    )

                    // Contres & Enchaînements
                    HStack(alignment: .top, spacing: 12) {
                        compactTagCard(title: "Contres probables", items: technique.counters, tint: TatamiTheme.dangerTarget)
                        compactTagCard(title: "Enchaînements", items: technique.followUps, tint: TatamiTheme.biomechGrip)
                    }

                    // Bouton de validation maîtrise
                    Button(action: onToggleMastered) {
                        HStack {
                            Image(systemName: isMastered ? "checkmark.circle.fill" : "circle")
                                .font(.system(size: 18, weight: .semibold))
                            Text(isMastered ? "Technique maîtrisée" : "Marquer comme maîtrisée")
                                .font(.system(size: 15, weight: .semibold, design: .rounded))
                        }
                        .foregroundStyle(isMastered ? Color.black : Color.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                        .background(
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .fill(isMastered ? TatamiTheme.accentSecondary : Color.white.opacity(0.10))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                                        .strokeBorder(Color.white.opacity(0.22), lineWidth: 0.75)
                                )
                        )
                    }
                    .buttonStyle(.plain)
                }
                .padding(18)
            }
            .background(TatamiTheme.studioBackground.ignoresSafeArea())
            .navigationTitle("Analyse Biomécanique")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Fermer") { dismiss() }
                        .foregroundStyle(TatamiTheme.accentPrimary)
                }
            }
        }
        .preferredColorScheme(.dark)
    }

    private func coachingSection(title: String, icon: String, tint: Color, items: [String]) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Label(title, systemImage: icon)
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundStyle(tint)
            ForEach(items, id: \.self) { item in
                HStack(alignment: .top, spacing: 10) {
                    Circle()
                        .fill(tint.opacity(0.85))
                        .frame(width: 6, height: 6)
                        .padding(.top, 6)
                    Text(item)
                        .font(TatamiTheme.bodyText)
                        .foregroundStyle(.white.opacity(0.88))
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .tatamiLiquidGlass(cornerRadius: TatamiTheme.radiusMedium)
    }

    private func compactTagCard(title: String, items: [String], tint: Color) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 12, weight: .bold, design: .rounded))
                .foregroundStyle(tint)
            ForEach(items, id: \.self) { item in
                Text("• \(item)")
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(.white.opacity(0.82))
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .tatamiLiquidGlass(cornerRadius: TatamiTheme.radiusMedium)
    }
}
