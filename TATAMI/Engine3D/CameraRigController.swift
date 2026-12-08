import Foundation
import simd

/// Contrôleur de caméra orbitale sphérique à amortissement fluide (60–120 Hz)
/// permettant d'observer chaque technique à 360° dans tous les angles, de zoomer sur les grips
/// et de basculer instantanément vers 6 angles tactiques prédéfinis.
public final class CameraRigController {
    // État courant (lissé)
    public private(set) var azimuthDeg: Float = 36
    public private(set) var elevationDeg: Float = 24
    public private(set) var distance: Float = 3.05
    public private(set) var target: SIMD3<Float> = [0, 0.45, 0]

    // État cible (piloté par gestes ou presets)
    public var targetAzimuthDeg: Float = 36
    public var targetElevationDeg: Float = 24
    public var targetDistance: Float = 3.05
    public var targetFocus: SIMD3<Float> = [0, 0.45, 0]

    public var autoOrbitEnabled: Bool = false
    public var autoOrbitSpeedDegPerSec: Float = 18.0

    public init() {}

    public func apply(preset: CameraPresetKind, immediate: Bool = false) {
        let cfg = preset.sphericalConfig
        targetAzimuthDeg = cfg.azimuth
        targetElevationDeg = cfg.elevation
        targetDistance = cfg.distance
        targetFocus = [0, cfg.targetY, 0]
        if immediate {
            azimuthDeg = targetAzimuthDeg
            elevationDeg = targetElevationDeg
            distance = targetDistance
            target = targetFocus
        }
    }

    public func orbit(deltaX: Float, deltaY: Float) {
        autoOrbitEnabled = false
        targetAzimuthDeg -= deltaX * 0.42
        targetElevationDeg = max(4, min(84, targetElevationDeg + deltaY * 0.34))
    }

    public func zoom(scaleDelta: Float) {
        targetDistance = max(1.15, min(5.4, targetDistance / max(0.5, scaleDelta)))
    }

    public func reset() {
        apply(preset: .freeOrbit)
    }

    /// Avance l'amortissement exponentiel indépendant du framerate.
    public func step(deltaTime dt: Float) {
        if autoOrbitEnabled {
            targetAzimuthDeg += autoOrbitSpeedDegPerSec * dt
        }
        let smoothing = 1 - exp(-10.5 * dt)
        azimuthDeg += (targetAzimuthDeg - azimuthDeg) * smoothing
        elevationDeg += (targetElevationDeg - elevationDeg) * smoothing
        distance += (targetDistance - distance) * smoothing
        target += (targetFocus - target) * smoothing
    }

    /// Position 3D cartésienne de la caméra autour du point focal.
    public var cameraPosition: SIMD3<Float> {
        let az = azimuthDeg * .pi / 180
        let el = elevationDeg * .pi / 180
        let horizontal = distance * cos(el)
        let x = target.x + horizontal * sin(az)
        let y = target.y + distance * sin(el)
        let z = target.z + horizontal * cos(az)
        return SIMD3<Float>(x, max(0.08, y), z)
    }
}
