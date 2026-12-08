import Foundation
#if canImport(RealityKit)
import RealityKit

/// Chargeur asynchrone d'animations Motion Capture (.usdz / .reality).
/// Permet d'intégrer des captures optiques haute fidélité (Rokoko, OptiTrack, Blender -> USDZ)
/// tout en basculant automatiquement sur le rig anatomique procédural lorsqu'un clip `.usdz`
/// n'est pas encore présent dans le bundle de l'application.
@MainActor
public final class MocapAssetLoader {
    public static let shared = MocapAssetLoader()

    private var cache: [String: Entity] = [:]

    private init() {}

    public func loadMocapEntityIfAvailable(for reference: MocapAssetReference) async -> Entity? {
        if let cached = cache[reference.usdzFileName] {
            return cached.clone(recursive: true)
        }

        let baseName = (reference.usdzFileName as NSString).deletingPathExtension
        let ext = (reference.usdzFileName as NSString).pathExtension
        guard Bundle.main.url(forResource: baseName, withExtension: ext.isEmpty ? "usdz" : ext) != nil else {
            return nil
        }

        do {
            let loaded = try await Entity.load(named: reference.usdzFileName)
            cache[reference.usdzFileName] = loaded
            return loaded.clone(recursive: true)
        } catch {
            return nil
        }
    }

    /// Recherche et synchronise la timeline d'animation USDZ à un instant normalisé `progress` ∈ [0, 1].
    public func scrub(entity: Entity, to progress: Float, duration: Double) {
        guard let animation = entity.availableAnimations.first else { return }
        let controller = entity.playAnimation(animation, transitionDuration: 0, startsPaused: true)
        controller.time = max(0, min(duration, Double(progress) * duration))
    }
}
#endif
