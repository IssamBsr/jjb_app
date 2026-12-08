import SwiftUI

/// Studio immersif 3D plein écran permettant d'examiner chaque technique de JJB sous tous les angles
/// avec HUD flottant Apple Liquid Glass, contrôle image par image, ralenti 0.25x–1.5x, miroir,
/// bascule Gi/No-Gi et calques biomécaniques 3D.
public struct TechniqueStudioView: View {
    @State private var viewModel: TechniqueStudioViewModel
    let isMastered: Bool
    let onToggleMastered: () -> Void
    @Environment(\.dismiss) private var dismiss

    public init(technique: Technique, isMastered: Bool, onToggleMastered: @escaping () -> Void) {
        self._viewModel = State(initialValue: TechniqueStudioViewModel(technique: technique))
        self.isMastered = isMastered
        self.onToggleMastered = onToggleMastered
    }

    public var body: some View {
        TimelineView(.animation) { timeline in
            ZStack {
                // 1. Viewport 3D RealityKit plein écran
                #if canImport(RealityKit)
                TatamiRealityView(
                    technique: viewModel.technique,
                    progress: viewModel.progress,
                    outfitMode: viewModel.outfitMode,
                    mirrored: viewModel.mirrored,
                    showBiomechanics: viewModel.showBiomechanics,
                    xrayPartner: viewModel.xrayPartner,
                    autoOrbit: viewModel.autoOrbit,
                    cameraPresetTrigger: (viewModel.activeCameraPreset, viewModel.cameraTriggerToken),
                    onCameraTelemetry: { az, el in
                        viewModel.cameraAzimuthDeg = az
                        viewModel.cameraElevationDeg = el
                    }
                )
                .ignoresSafeArea()
                #else
                TatamiTheme.studioBackground.ignoresSafeArea()
                #endif

                // 2. HUD Spatial flottant Apple Liquid Glass
                VStack(spacing: 0) {
                    topControlBar
                        .padding(.horizontal, 16)
                        .padding(.top, 8)

                    Spacer()

                    HStack(alignment: .bottom) {
                        phaseInstructionPill
                        Spacer()
                        cameraPresetRail
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 12)

                    bottomTimelineDock
                        .padding(.horizontal, 16)
                        .padding(.bottom, 14)
                }
            }
            .onChange(of: timeline.date) { oldDate, newDate in
                let dt = min(0.05, max(0, newDate.timeIntervalSince(oldDate)))
                viewModel.tick(deltaTime: dt)
            }
        }
        .navigationBarBackButtonHidden(true)
        .sheet(isPresented: $viewModel.showCoachingSheet) {
            CoachingSheetView(
                technique: viewModel.technique,
                activePhase: viewModel.activePhase,
                isMastered: isMastered,
                onToggleMastered: onToggleMastered
            )
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.visible)
        }
        .preferredColorScheme(.dark)
    }

    // MARK: - Barre Supérieure Spatiale
    private var topControlBar: some View {
        HStack(spacing: 10) {
            Button { dismiss() } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 40, height: 40)
                    .tatamiLiquidGlass(cornerRadius: 20)
            }
            .buttonStyle(.plain)

            VStack(alignment: .leading, spacing: 2) {
                Text(viewModel.technique.name)
                    .font(.system(size: 15, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white)
                    .lineLimit(1)
                HStack(spacing: 8) {
                    BeltRankBadge(belt: viewModel.technique.belt, compact: true)
                    Text(String(format: "AZ %.0f° · EL %.0f°", viewModel.cameraAzimuthDeg, viewModel.cameraElevationDeg))
                        .font(TatamiTheme.captionMono)
                        .foregroundStyle(.white.opacity(0.60))
                }
            }

            Spacer()

            // Bascule Gi / No-Gi temps réel sur les personnages 3D
            Button {
                withAnimation(TatamiTheme.springSnappy) {
                    viewModel.outfitMode = viewModel.outfitMode == .gi ? .noGi : .gi
                }
            } label: {
                Text(viewModel.outfitMode.rawValue)
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .frame(height: 36)
                    .tatamiLiquidGlass(cornerRadius: 18)
            }
            .buttonStyle(.plain)

            // Fiche biomécanique complète
            Button { viewModel.showCoachingSheet = true } label: {
                Image(systemName: "text.book.closed.fill")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(TatamiTheme.accentPrimary)
                    .frame(width: 40, height: 40)
                    .tatamiLiquidGlass(cornerRadius: 20)
            }
            .buttonStyle(.plain)
        }
    }

    // MARK: - Carte Instruction Phase Active
    private var phaseInstructionPill: some View {
        Group {
            if let phase = viewModel.activePhase {
                VStack(alignment: .leading, spacing: 5) {
                    HStack(spacing: 6) {
                        Text("ÉTAPE \(phase.index + 1)/\(viewModel.technique.phases.count)")
                            .font(TatamiTheme.captionMono)
                            .foregroundStyle(TatamiTheme.accentPrimary)
                        Text("·")
                            .foregroundStyle(.white.opacity(0.4))
                        Text(phase.title)
                            .font(.system(size: 13, weight: .semibold, design: .rounded))
                            .foregroundStyle(.white)
                    }
                    Text(phase.instruction)
                        .font(.system(size: 12.5, weight: .regular))
                        .foregroundStyle(.white.opacity(0.84))
                        .lineLimit(3)
                }
                .padding(14)
                .frame(maxWidth: 270, alignment: .leading)
                .tatamiLiquidGlass(cornerRadius: 18)
            }
        }
    }

    // MARK: - Rail Tactique Multi-Angles 3D
    private var cameraPresetRail: some View {
        VStack(spacing: 7) {
            ForEach(CameraPresetKind.allCases) { preset in
                let isSelected = viewModel.activeCameraPreset == preset && !viewModel.autoOrbit
                Button {
                    viewModel.selectCamera(preset)
                } label: {
                    Image(systemName: preset.sfSymbol)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(isSelected ? Color.black : Color.white.opacity(0.88))
                        .frame(width: 40, height: 40)
                        .background(
                            Circle()
                                .fill(isSelected ? TatamiTheme.accentSecondary : Color.white.opacity(0.08))
                                .overlay(Circle().strokeBorder(Color.white.opacity(0.16), lineWidth: 0.7))
                        )
                }
                .buttonStyle(.plain)
                .accessibilityLabel(preset.rawValue)
            }
        }
        .padding(6)
        .tatamiLiquidGlass(cornerRadius: 26)
    }

    // MARK: - Dock Timeline & Outils Biomécaniques
    private var bottomTimelineDock: some View {
        VStack(spacing: 12) {
            // Sélecteur rapide des 4 phases
            HStack(spacing: 6) {
                ForEach(viewModel.technique.phases) { phase in
                    let active = viewModel.activePhaseIndex == phase.index
                    Button {
                        withAnimation(TatamiTheme.springSnappy) {
                            viewModel.jumpToPhase(phase.index)
                        }
                    } label: {
                        Text("\(phase.index + 1). \(phase.title)")
                            .font(.system(size: 11, weight: .semibold, design: .rounded))
                            .lineLimit(1)
                            .foregroundStyle(active ? Color.black : Color.white.opacity(0.75))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .frame(maxWidth: .infinity)
                            .background(
                                Capsule()
                                    .fill(active ? TatamiTheme.accentSecondary : Color.white.opacity(0.07))
                            )
                    }
                    .buttonStyle(.plain)
                }
            }

            // Scrubber continu 0% -> 100%
            Slider(value: $viewModel.progress, in: 0...1)
                .tint(TatamiTheme.accentPrimary)

            // Contrôles transport & options avancées
            HStack(spacing: 8) {
                Button { viewModel.togglePlayPause() } label: {
                    Image(systemName: viewModel.isPlaying ? "pause.fill" : "play.fill")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(.black)
                        .frame(width: 42, height: 36)
                        .background(Capsule().fill(TatamiTheme.accentSecondary))
                }
                .buttonStyle(.plain)

                Button { viewModel.cycleSpeed() } label: {
                    Text(String(format: "%.2gx", viewModel.playbackSpeed))
                        .font(TatamiTheme.captionMono)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .frame(height: 36)
                        .background(Capsule().fill(Color.white.opacity(0.10)))
                }
                .buttonStyle(.plain)

                Spacer()

                iconToggle(symbol: "repeat.1", active: viewModel.loopActivePhase, label: "Boucle étape") {
                    viewModel.loopActivePhase.toggle()
                }
                iconToggle(symbol: "arrow.left.and.right.righttriangle.left.righttriangle.right", active: viewModel.mirrored, label: "Miroir") {
                    viewModel.mirrored.toggle()
                }
                iconToggle(symbol: "cube.transparent", active: viewModel.xrayPartner, label: "Transparence") {
                    viewModel.xrayPartner.toggle()
                }
                iconToggle(symbol: "point.3.connected.trianglepath.dotted", active: viewModel.showBiomechanics, label: "Biomécanique") {
                    viewModel.showBiomechanics.toggle()
                }
                iconToggle(symbol: "rotate.3d", active: viewModel.autoOrbit, label: "Orbite 360°") {
                    viewModel.autoOrbit.toggle()
                }
            }
        }
        .padding(14)
        .tatamiLiquidGlass(cornerRadius: 24)
    }

    private func iconToggle(symbol: String, active: Bool, label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(active ? Color.black : Color.white.opacity(0.84))
                .frame(width: 36, height: 36)
                .background(
                    Circle()
                        .fill(active ? TatamiTheme.accentPrimary : Color.white.opacity(0.08))
                )
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }
}
