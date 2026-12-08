import Foundation
import Observation

/// ViewModel du studio de visualisation 3D multi-angles.
/// Pilote la timeline d'animation (0.25x à 1.5x), le scrubbing étape par étape,
/// le mode boucle sur une phase, le miroir gauche/droite, les presets caméra et les calques biomécaniques.
@Observable
public final class TechniqueStudioViewModel {
    public let technique: Technique

    public var progress: Float = 0.0
    public var isPlaying: Bool = true
    public var playbackSpeed: Double = 0.75
    public var loopActivePhase: Bool = false
    public var mirrored: Bool = false
    public var showBiomechanics: Bool = true
    public var xrayPartner: Bool = false
    public var autoOrbit: Bool = false
    public var outfitMode: OutfitMode
    public var activeCameraPreset: CameraPresetKind
    public var cameraTriggerToken: UUID = UUID()
    public var cameraAzimuthDeg: Float = 36
    public var cameraElevationDeg: Float = 24
    public var showCoachingSheet: Bool = false

    private var lockedPhaseIndex: Int = 0
    public let availableSpeeds: [Double] = [0.25, 0.5, 0.75, 1.0, 1.5]

    public init(technique: Technique) {
        self.technique = technique
        self.outfitMode = technique.discipline == .noGi ? .noGi : .gi
        self.activeCameraPreset = technique.recommendedCamera
    }

    public var activePhaseIndex: Int {
        technique.activePhaseIndex(at: progress)
    }

    public var activePhase: TechniquePhase? {
        guard technique.phases.indices.contains(activePhaseIndex) else { return nil }
        return technique.phases[activePhaseIndex]
    }

    public func tick(deltaTime dt: Double) {
        guard isPlaying, technique.phases.count > 1 else { return }
        let baseCycleDuration = max(2.5, technique.mocapAsset.durationSeconds)
        let increment = Float((dt * playbackSpeed) / baseCycleDuration)

        if loopActivePhase {
            let segment = 1.0 / Float(technique.phases.count - 1)
            let start = Float(lockedPhaseIndex) * segment
            let end = min(1.0, start + segment)
            var next = progress + increment
            if next > end { next = start }
            progress = next
        } else {
            var next = progress + increment
            if next > 1.0 { next -= 1.0 }
            progress = next
        }
    }

    public func jumpToPhase(_ index: Int) {
        guard technique.phases.count > 1 else {
            progress = 0
            return
        }
        let clamped = max(0, min(technique.phases.count - 1, index))
        lockedPhaseIndex = clamped
        progress = Float(clamped) / Float(technique.phases.count - 1)
    }

    public func selectCamera(_ preset: CameraPresetKind) {
        activeCameraPreset = preset
        autoOrbit = false
        cameraTriggerToken = UUID()
    }

    public func togglePlayPause() {
        isPlaying.toggle()
    }

    public func cycleSpeed() {
        if let idx = availableSpeeds.firstIndex(of: playbackSpeed) {
            playbackSpeed = availableSpeeds[(idx + 1) % availableSpeeds.count]
        } else {
            playbackSpeed = 1.0
        }
    }
}
