import Foundation
import simd
#if canImport(RealityKit)
import RealityKit
import UIKit

/// Moteur de surcouches biomécaniques 3D dans RealityKit :
/// affiche les anneaux spatiaux de saisie (Grips) et les vecteurs de force / levier
/// directement positionnés dans l'espace 3D autour des pratiquants.
public final class BiomechanicsOverlayEngine {
    public let rootEntity = Entity()

    public init() {
        rootEntity.name = "BiomechanicsOverlayRoot"
    }

    public func update(for phase: TechniquePhase, visible: Bool, mirrored: Bool) {
        rootEntity.children.removeAll()
        rootEntity.isEnabled = visible
        guard visible else { return }

        let mirrorX: Float = mirrored ? -1 : 1

        // 1. Anneaux de grips spatiaux (Teal émissif)
        var gripMat = UnlitMaterial(color: UIColor(red: 0.18, green: 0.88, blue: 0.84, alpha: 0.92))
        gripMat.blending = .transparent(opacity: .init(scale: 0.92))

        for grip in phase.grips {
            let ring = ModelEntity(mesh: .generateSphere(radius: grip.isPrimary ? 0.048 : 0.036), materials: [gripMat])
            ring.position = [grip.worldPosition.x * mirrorX, grip.worldPosition.y, grip.worldPosition.z]
            rootEntity.addChild(ring)
        }

        // 2. Vecteurs de force & leviers (Ambre émissif)
        let forceMat = UnlitMaterial(color: UIColor(red: 1.0, green: 0.58, blue: 0.20, alpha: 0.95))
        for vec in phase.forceVectors {
            let dir = SIMD3<Float>(vec.direction.x * mirrorX, vec.direction.y, vec.direction.z)
            let length = simd_length(dir)
            guard length > 0.01 else { continue }

            let origin = SIMD3<Float>(vec.origin.x * mirrorX, vec.origin.y, vec.origin.z)
            let unit = dir / length

            let shaft = ModelEntity(mesh: .generateCylinder(height: length, radius: 0.012), materials: [forceMat])
            let arrowRoot = Entity()
            arrowRoot.position = origin + unit * (length * 0.5)
            arrowRoot.orientation = simd_quatf(from: [0, 1, 0], to: unit)
            arrowRoot.addChild(shaft)

            let headMesh: MeshResource
            if #available(iOS 18.0, *) {
                headMesh = .generateCone(height: 0.075, radius: 0.032)
            } else {
                headMesh = .generateSphere(radius: 0.032)
            }
            let head = ModelEntity(mesh: headMesh, materials: [forceMat])
            head.position = [0, length * 0.5 + 0.03, 0]
            arrowRoot.addChild(head)

            rootEntity.addChild(arrowRoot)
        }
    }
}
#endif
