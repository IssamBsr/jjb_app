import SwiftUI
#if canImport(RealityKit)
import RealityKit

/// Viewport 3D RealityKit haute fluidité (120 Hz ProMotion) avec éclairage studio 3 points,
/// tatami futuriste minimaliste, double rig anatomique PBR (ou clip Motion Capture `.usdz`),
/// gestes natifs 360° (glisser pour orbiter, pincer pour zoomer, double-tap pour recentrer).
public struct TatamiRealityView: UIViewRepresentable {
    public let technique: Technique
    public let progress: Float
    public let outfitMode: OutfitMode
    public let mirrored: Bool
    public let showBiomechanics: Bool
    public let xrayPartner: Bool
    public let autoOrbit: Bool
    public let cameraPresetTrigger: (preset: CameraPresetKind, token: UUID)
    public let onCameraTelemetry: ((Float, Float) -> Void)?

    public init(
        technique: Technique,
        progress: Float,
        outfitMode: OutfitMode,
        mirrored: Bool,
        showBiomechanics: Bool,
        xrayPartner: Bool,
        autoOrbit: Bool,
        cameraPresetTrigger: (preset: CameraPresetKind, token: UUID),
        onCameraTelemetry: ((Float, Float) -> Void)? = nil
    ) {
        self.technique = technique
        self.progress = progress
        self.outfitMode = outfitMode
        self.mirrored = mirrored
        self.showBiomechanics = showBiomechanics
        self.xrayPartner = xrayPartner
        self.autoOrbit = autoOrbit
        self.cameraPresetTrigger = cameraPresetTrigger
        self.onCameraTelemetry = onCameraTelemetry
    }

    public func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    public func makeUIView(context: Context) -> ARView {
        let arView = ARView(frame: .zero, cameraMode: .nonAR, automaticallyConfigureSession: false)
        arView.environment.background = .color(UIColor(red: 0.035, green: 0.042, blue: 0.056, alpha: 1))
        arView.renderOptions = [.disableMotionBlur, .disableDepthOfField]

        context.coordinator.setupScene(in: arView, technique: technique, outfit: outfitMode)
        context.coordinator.installGestures(on: arView)
        context.coordinator.startDisplayLink()
        return arView
    }

    public func updateUIView(_ uiView: ARView, context: Context) {
        let coord = context.coordinator
        coord.onCameraTelemetry = onCameraTelemetry
        coord.cameraController.autoOrbitEnabled = autoOrbit

        if coord.lastPresetToken != cameraPresetTrigger.token {
            coord.lastPresetToken = cameraPresetTrigger.token
            coord.cameraController.apply(preset: cameraPresetTrigger.preset)
        }

        coord.updateFrame(
            technique: technique,
            progress: progress,
            outfit: outfitMode,
            mirrored: mirrored,
            showBiomechanics: showBiomechanics,
            xrayPartner: xrayPartner
        )
    }

    public static func dismantleUIView(_ uiView: ARView, coordinator: Coordinator) {
        coordinator.stopDisplayLink()
    }

    // MARK: - Coordinator
    public final class Coordinator: NSObject {
        let cameraController = CameraRigController()
        let overlayEngine = BiomechanicsOverlayEngine()
        var lastPresetToken: UUID?
        var onCameraTelemetry: ((Float, Float) -> Void)?

        private let worldAnchor = AnchorEntity(world: .zero)
        private let cameraEntity = PerspectiveCamera()
        private var toriRig: AnatomicalFighterRig?
        private var ukeRig: AnatomicalFighterRig?
        private var activeMocapEntity: Entity?
        private var loadedTechniqueId: String?
        private var smoothedKeyframe: GrapplingKeyframe?
        private var displayLink: CADisplayLink?
        private var lastTimestamp: CFTimeInterval = 0
        private var elapsedTimeSec: Double = 0

        func setupScene(in arView: ARView, technique: Technique, outfit: OutfitMode) {
            // Tatami minimaliste Apple Studio
            let matEntity = buildStudioTatami()
            worldAnchor.addChild(matEntity)

            // Éclairage studio 3 points (Key, Fill, Rim) pour une lecture parfaite des volumes 3D
            addStudioLights(to: worldAnchor)

            // Rigs anatomiques Tori & Uke
            let tori = AnatomicalFighterRig(role: .tori, belt: technique.belt, outfit: outfit)
            let uke = AnatomicalFighterRig(role: .uke, belt: .blue, outfit: outfit)
            worldAnchor.addChild(tori.rootEntity)
            worldAnchor.addChild(uke.rootEntity)
            worldAnchor.addChild(overlayEngine.rootEntity)
            self.toriRig = tori
            self.ukeRig = uke

            // Caméra perspective haute précision (FOV 42° cinématique sans distorsion)
            cameraEntity.camera.fieldOfViewInDegrees = 42
            cameraController.apply(preset: technique.recommendedCamera, immediate: true)
            updateCameraTransform()
            worldAnchor.addChild(cameraEntity)

            arView.scene.addAnchor(worldAnchor)
        }

        private func buildStudioTatami() -> Entity {
            let group = Entity()

            var matPBR = PhysicallyBasedMaterial()
            matPBR.baseColor = .init(tint: UIColor(red: 0.08, green: 0.095, blue: 0.125, alpha: 1))
            matPBR.roughness = .init(floatLiteral: 0.72)
            matPBR.metallic = .init(floatLiteral: 0.06)

            let floor = ModelEntity(mesh: .generateCylinder(height: 0.04, radius: 2.35), materials: [matPBR])
            floor.position = [0, -0.02, 0]
            group.addChild(floor)

            // Anneau spatial périmétrique subtil
            let ringMat = UnlitMaterial(color: UIColor(red: 0.24, green: 0.68, blue: 1.0, alpha: 0.35))
            let outerRing = ModelEntity(mesh: .generateCylinder(height: 0.004, radius: 1.65), materials: [ringMat])
            outerRing.position = [0, 0.001, 0]
            group.addChild(outerRing)

            return group
        }

        private func addStudioLights(to anchor: AnchorEntity) {
            // Key Light chaude frontale-supérieure
            let keyLight = DirectionalLight()
            keyLight.light.intensity = 2200
            keyLight.light.color = UIColor(red: 1.0, green: 0.98, blue: 0.95, alpha: 1)
            keyLight.shadow = DirectionalLightComponent.Shadow(maximumDistance: 6, depthBias: 1.5)
            keyLight.look(at: [0, 0.3, 0], from: [2.4, 3.8, 2.2], relativeTo: nil)
            anchor.addChild(keyLight)

            // Fill Light froide latérale
            let fillLight = DirectionalLight()
            fillLight.light.intensity = 950
            fillLight.light.color = UIColor(red: 0.72, green: 0.86, blue: 1.0, alpha: 1)
            fillLight.look(at: [0, 0.4, 0], from: [-3.0, 2.2, 1.4], relativeTo: nil)
            anchor.addChild(fillLight)

            // Rim Light arrière pour détacher nettement les membres enchevêtrés
            let rimLight = DirectionalLight()
            rimLight.light.intensity = 1400
            rimLight.light.color = UIColor(red: 0.68, green: 0.88, blue: 1.0, alpha: 1)
            rimLight.look(at: [0, 0.4, 0], from: [-0.8, 2.5, -3.2], relativeTo: nil)
            anchor.addChild(rimLight)
        }

        func updateFrame(
            technique: Technique,
            progress: Float,
            outfit: OutfitMode,
            mirrored: Bool,
            showBiomechanics: Bool,
            xrayPartner: Bool
        ) {
            // Vérification d'un éventuel asset USDZ Motion Capture lors du changement de technique
            if loadedTechniqueId != technique.id {
                loadedTechniqueId = technique.id
                activeMocapEntity?.removeFromParent()
                activeMocapEntity = nil

                Task { @MainActor in
                    if let mocap = await MocapAssetLoader.shared.loadMocapEntityIfAvailable(for: technique.mocapAsset) {
                        self.activeMocapEntity = mocap
                        self.worldAnchor.addChild(mocap)
                        self.toriRig?.rootEntity.isEnabled = false
                        self.ukeRig?.rootEntity.isEnabled = false
                    } else {
                        self.toriRig?.rootEntity.isEnabled = true
                        self.ukeRig?.rootEntity.isEnabled = true
                    }
                }
            }

            if let mocap = activeMocapEntity {
                Task { @MainActor in
                    MocapAssetLoader.shared.scrub(
                        entity: mocap,
                        to: progress,
                        duration: technique.mocapAsset.durationSeconds
                    )
                }
            } else {
                let targetPose = HumanMotionEngine.sampleRealisticKeyframe(
                    for: technique,
                    progress: progress,
                    timeSec: elapsedTimeSec,
                    mirrored: mirrored,
                    resolveCollisions: true
                )
                let finalPose: GrapplingKeyframe
                if let prev = smoothedKeyframe, loadedTechniqueId == technique.id {
                    finalPose = HumanMotionEngine.smoothTemporal(current: prev, target: targetPose, deltaTime: 1.0 / 60.0)
                } else {
                    finalPose = targetPose
                }
                smoothedKeyframe = finalPose
                toriRig?.setOutfit(outfit, belt: technique.belt)
                ukeRig?.setOutfit(outfit, belt: .blue)
                toriRig?.apply(pose: finalPose.tori)
                ukeRig?.apply(pose: finalPose.uke)
                ukeRig?.setTranslucent(xrayPartner)
            }

            let activePhaseIdx = technique.activePhaseIndex(at: progress)
            if technique.phases.indices.contains(activePhaseIdx) {
                overlayEngine.update(
                    for: technique.phases[activePhaseIdx],
                    visible: showBiomechanics,
                    mirrored: mirrored
                )
            }
        }

        // MARK: - Gestes Tactiles 360°
        func installGestures(on view: ARView) {
            let pan = UIPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
            let pinch = UIPinchGestureRecognizer(target: self, action: #selector(handlePinch(_:)))
            let doubleTap = UITapGestureRecognizer(target: self, action: #selector(handleDoubleTap))
            doubleTap.numberOfTapsRequired = 2
            view.addGestureRecognizer(pan)
            view.addGestureRecognizer(pinch)
            view.addGestureRecognizer(doubleTap)
        }

        @objc private func handlePan(_ gesture: UIPanGestureRecognizer) {
            let translation = gesture.translation(in: gesture.view)
            cameraController.orbit(deltaX: Float(translation.x), deltaY: Float(translation.y))
            gesture.setTranslation(.zero, in: gesture.view)
        }

        @objc private func handlePinch(_ gesture: UIPinchGestureRecognizer) {
            cameraController.zoom(scaleDelta: Float(gesture.scale))
            gesture.scale = 1.0
        }

        @objc private func handleDoubleTap() {
            cameraController.reset()
        }

        // MARK: - Boucle Caméra 120 Hz
        func startDisplayLink() {
            let link = CADisplayLink(target: self, selector: #selector(tick(_:)))
            link.add(to: .main, forMode: .common)
            displayLink = link
        }

        func stopDisplayLink() {
            displayLink?.invalidate()
            displayLink = nil
        }

        @objc private func tick(_ link: CADisplayLink) {
            if lastTimestamp == 0 { lastTimestamp = link.timestamp }
            let dt = Float(min(0.05, max(0.001, link.timestamp - lastTimestamp)))
            lastTimestamp = link.timestamp
            elapsedTimeSec += Double(dt)
            cameraController.step(deltaTime: dt)
            updateCameraTransform()
            onCameraTelemetry?(cameraController.azimuthDeg, cameraController.elevationDeg)
        }

        private func updateCameraTransform() {
            cameraEntity.look(at: cameraController.target, from: cameraController.cameraPosition, relativeTo: nil)
        }
    }
}
#endif
