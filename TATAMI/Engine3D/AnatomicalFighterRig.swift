import Foundation
import simd

/// Mode vestimentaire 3D temps réel des pratiquants sur le tatami.
public enum OutfitMode: String, CaseIterable {
    case gi = "Gi"
    case noGi = "No-Gi"
}

#if canImport(RealityKit)
import RealityKit
import UIKit

/// Personnage 3D anatomique articulé haute fidélité pour RealityKit.
/// Construit une hiérarchie squelettique réaliste de 22 segments PBR (peau, kimono tissé ou rashguard,
/// ceinture dynamique IBJJF) avec support natif du mode transparence anatomique (X-Ray) pour lire
/// clairement les grips et positions enfouies sous tous les angles.
public final class AnatomicalFighterRig {
    public enum Role {
        case tori // Attaquant (Kimono Blanc / Rashguard Titanium)
        case uke  // Partenaire (Kimono Bleu Nuit / Rashguard Graphite)
    }

    public let role: Role
    public let rootEntity = Entity()

    // Noeuds squelettiques hiérarchiques
    private let pelvis = Entity()
    private let spineNode = Entity()
    private let chestNode = Entity()
    private let headNode = Entity()

    private let leftShoulderNode = Entity()
    private let leftElbowNode = Entity()
    private let rightShoulderNode = Entity()
    private let rightElbowNode = Entity()

    private let leftHipNode = Entity()
    private let leftKneeNode = Entity()
    private let leftAnkleNode = Entity()

    private let rightHipNode = Entity()
    private let rightKneeNode = Entity()
    private let rightAnkleNode = Entity()

    private var beltEntities: [ModelEntity] = []
    private var clothingEntities: [ModelEntity] = []
    private var skinEntities: [ModelEntity] = []

    public init(role: Role, belt: BeltRank = .blue, outfit: OutfitMode = .gi) {
        self.role = role
        rootEntity.name = role == .tori ? "ToriRig" : "UkeRig"
        buildAnatomicalHierarchy(belt: belt, outfit: outfit)
    }

    // MARK: - Construction Anatomique PBR
    private func buildAnatomicalHierarchy(belt: BeltRank, outfit: OutfitMode) {
        let skinMat = makeSkinMaterial()
        let topMat = makeTopMaterial(outfit: outfit)
        let pantsMat = makePantsMaterial(outfit: outfit)
        let beltMat = makeBeltMaterial(belt: belt)

        rootEntity.addChild(pelvis)

        // Bassin anatomique
        let pelvisMesh = ModelEntity(mesh: .generateBox(size: [0.30, 0.16, 0.19], cornerRadius: 0.075), materials: [pantsMat])
        pelvis.addChild(pelvisMesh)
        clothingEntities.append(pelvisMesh)

        // Ceinture IBJJF autour du bassin (mode Gi)
        let beltBand = ModelEntity(mesh: .generateBox(size: [0.325, 0.048, 0.215], cornerRadius: 0.022), materials: [beltMat])
        beltBand.position = [0, 0.055, 0]
        pelvis.addChild(beltBand)
        beltEntities.append(beltBand)

        let beltKnot = ModelEntity(mesh: .generateSphere(radius: 0.036), materials: [beltMat])
        beltKnot.position = [0, 0.055, 0.115]
        pelvis.addChild(beltKnot)
        beltEntities.append(beltKnot)

        // Colonne lombaire & thorax sculpté
        spineNode.position = [0, 0.09, 0]
        pelvis.addChild(spineNode)

        let abdomen = ModelEntity(mesh: .generateBox(size: [0.27, 0.20, 0.17], cornerRadius: 0.07), materials: [topMat])
        abdomen.position = [0, 0.10, 0]
        spineNode.addChild(abdomen)
        clothingEntities.append(abdomen)

        chestNode.position = [0, 0.20, 0]
        spineNode.addChild(chestNode)

        let torso = ModelEntity(mesh: .generateBox(size: [0.35, 0.26, 0.20], cornerRadius: 0.085), materials: [topMat])
        torso.position = [0, 0.12, 0]
        chestNode.addChild(torso)
        clothingEntities.append(torso)

        // Cou & Tête anatomique
        headNode.position = [0, 0.27, 0]
        chestNode.addChild(headNode)

        let neck = ModelEntity(mesh: .generateCylinder(height: 0.09, radius: 0.056), materials: [skinMat])
        neck.position = [0, 0.04, 0]
        headNode.addChild(neck)
        skinEntities.append(neck)

        let cranium = ModelEntity(mesh: .generateSphere(radius: 0.108), materials: [skinMat])
        cranium.scale = [0.92, 1.08, 0.98]
        cranium.position = [0, 0.155, 0.01]
        headNode.addChild(cranium)
        skinEntities.append(cranium)

        // Membres supérieurs (Épaules -> Coudes -> Avant-bras -> Mains)
        attachArm(
            shoulderNode: leftShoulderNode,
            elbowNode: leftElbowNode,
            side: -1,
            topMat: topMat,
            skinMat: skinMat,
            outfit: outfit
        )
        attachArm(
            shoulderNode: rightShoulderNode,
            elbowNode: rightElbowNode,
            side: 1,
            topMat: topMat,
            skinMat: skinMat,
            outfit: outfit
        )

        // Membres inférieurs (Hanches -> Genoux -> Chevilles -> Pieds)
        attachLeg(
            hipNode: leftHipNode,
            kneeNode: leftKneeNode,
            ankleNode: leftAnkleNode,
            side: -1,
            pantsMat: pantsMat,
            skinMat: skinMat,
            outfit: outfit
        )
        attachLeg(
            hipNode: rightHipNode,
            kneeNode: rightKneeNode,
            ankleNode: rightAnkleNode,
            side: 1,
            pantsMat: pantsMat,
            skinMat: skinMat,
            outfit: outfit
        )

        setOutfit(outfit, belt: belt)
    }

    private func attachArm(
        shoulderNode: Entity,
        elbowNode: Entity,
        side: Float,
        topMat: PhysicallyBasedMaterial,
        skinMat: PhysicallyBasedMaterial,
        outfit: OutfitMode
    ) {
        shoulderNode.position = [side * 0.21, 0.21, 0]
        chestNode.addChild(shoulderNode)

        let deltoid = ModelEntity(mesh: .generateSphere(radius: 0.068), materials: [topMat])
        shoulderNode.addChild(deltoid)
        clothingEntities.append(deltoid)

        let upperArm = ModelEntity(mesh: .generateCylinder(height: 0.28, radius: 0.052), materials: [topMat])
        upperArm.position = [0, -0.14, 0]
        shoulderNode.addChild(upperArm)
        clothingEntities.append(upperArm)

        elbowNode.position = [0, -0.28, 0]
        shoulderNode.addChild(elbowNode)

        let elbowJoint = ModelEntity(mesh: .generateSphere(radius: 0.046), materials: [outfit == .gi ? topMat : skinMat])
        elbowNode.addChild(elbowJoint)

        let forearm = ModelEntity(mesh: .generateCylinder(height: 0.25, radius: 0.043), materials: [outfit == .gi ? topMat : skinMat])
        forearm.position = [0, -0.125, 0]
        elbowNode.addChild(forearm)

        let hand = ModelEntity(mesh: .generateBox(size: [0.065, 0.095, 0.032], cornerRadius: 0.015), materials: [skinMat])
        hand.position = [0, -0.275, 0.01]
        elbowNode.addChild(hand)
        skinEntities.append(hand)
    }

    private func attachLeg(
        hipNode: Entity,
        kneeNode: Entity,
        ankleNode: Entity,
        side: Float,
        pantsMat: PhysicallyBasedMaterial,
        skinMat: PhysicallyBasedMaterial,
        outfit: OutfitMode
    ) {
        hipNode.position = [side * 0.105, -0.05, 0]
        pelvis.addChild(hipNode)

        let hipCap = ModelEntity(mesh: .generateSphere(radius: 0.082), materials: [pantsMat])
        hipNode.addChild(hipCap)
        clothingEntities.append(hipCap)

        let thigh = ModelEntity(mesh: .generateCylinder(height: 0.42, radius: 0.074), materials: [pantsMat])
        thigh.position = [0, -0.21, 0]
        hipNode.addChild(thigh)
        clothingEntities.append(thigh)

        kneeNode.position = [0, -0.42, 0]
        hipNode.addChild(kneeNode)

        let kneeCap = ModelEntity(mesh: .generateSphere(radius: 0.058), materials: [outfit == .gi ? pantsMat : skinMat])
        kneeNode.addChild(kneeCap)

        let calf = ModelEntity(mesh: .generateCylinder(height: 0.40, radius: 0.054), materials: [outfit == .gi ? pantsMat : skinMat])
        calf.position = [0, -0.20, 0]
        kneeNode.addChild(calf)

        ankleNode.position = [0, -0.40, 0]
        kneeNode.addChild(ankleNode)

        let foot = ModelEntity(mesh: .generateBox(size: [0.082, 0.055, 0.21], cornerRadius: 0.025), materials: [skinMat])
        foot.position = [0, -0.025, 0.06]
        ankleNode.addChild(foot)
        skinEntities.append(foot)
    }

    // MARK: - Mise à jour Pose & Matériaux en Temps Réel
    public func apply(pose: FighterPose) {
        pelvis.position = pose.rootPosition
        pelvis.orientation = quaternion(fromDegrees: pose.rootRotation)
        spineNode.orientation = quaternion(fromDegrees: pose.spine)
        chestNode.orientation = quaternion(fromDegrees: pose.chest)
        headNode.orientation = quaternion(fromDegrees: pose.head)

        leftShoulderNode.orientation = quaternion(fromDegrees: pose.leftShoulder)
        leftElbowNode.orientation = simd_quatf(angle: rad(-pose.leftElbow), axis: [1, 0, 0])

        rightShoulderNode.orientation = quaternion(fromDegrees: pose.rightShoulder)
        rightElbowNode.orientation = simd_quatf(angle: rad(-pose.rightElbow), axis: [1, 0, 0])

        leftHipNode.orientation = quaternion(fromDegrees: pose.leftHip)
        leftKneeNode.orientation = simd_quatf(angle: rad(pose.leftKnee), axis: [1, 0, 0])
        leftAnkleNode.orientation = simd_quatf(angle: rad(pose.leftAnkle), axis: [1, 0, 0])

        rightHipNode.orientation = quaternion(fromDegrees: pose.rightHip)
        rightKneeNode.orientation = simd_quatf(angle: rad(pose.rightKnee), axis: [1, 0, 0])
        rightAnkleNode.orientation = simd_quatf(angle: rad(pose.rightAnkle), axis: [1, 0, 0])
    }

    public func setOutfit(_ outfit: OutfitMode, belt: BeltRank) {
        let beltMat = makeBeltMaterial(belt: belt)
        for entity in beltEntities {
            entity.isEnabled = (outfit == .gi)
            entity.model?.materials = [beltMat]
        }
        let topMat = makeTopMaterial(outfit: outfit)
        for entity in clothingEntities {
            entity.model?.materials = [topMat]
        }
    }

    /// Rend Uke semi-translucide (mode Anatomie / X-Ray) pour visualiser instantanément
    /// les saisies cachées derrière le dos ou sous les jambes.
    public func setTranslucent(_ enabled: Bool) {
        let alpha: Float = enabled ? 0.34 : 1.0
        for entity in (clothingEntities + skinEntities + beltEntities) {
            guard var pbr = entity.model?.materials.first as? PhysicallyBasedMaterial else { continue }
            pbr.blending = enabled ? .transparent(opacity: .init(scale: alpha)) : .opaque
            entity.model?.materials = [pbr]
        }
    }

    // MARK: - Matériaux PBR Studio
    private func makeSkinMaterial() -> PhysicallyBasedMaterial {
        var mat = PhysicallyBasedMaterial()
        let tint = role == .tori
            ? UIColor(red: 0.78, green: 0.62, blue: 0.51, alpha: 1)
            : UIColor(red: 0.72, green: 0.56, blue: 0.45, alpha: 1)
        mat.baseColor = .init(tint: tint)
        mat.roughness = .init(floatLiteral: 0.54)
        mat.metallic = .init(floatLiteral: 0.02)
        mat.clearcoat = .init(floatLiteral: 0.12)
        return mat
    }

    private func makeTopMaterial(outfit: OutfitMode) -> PhysicallyBasedMaterial {
        var mat = PhysicallyBasedMaterial()
        switch (role, outfit) {
        case (.tori, .gi):
            mat.baseColor = .init(tint: UIColor(red: 0.93, green: 0.95, blue: 0.97, alpha: 1))
            mat.roughness = .init(floatLiteral: 0.86)
        case (.uke, .gi):
            mat.baseColor = .init(tint: UIColor(red: 0.11, green: 0.21, blue: 0.40, alpha: 1))
            mat.roughness = .init(floatLiteral: 0.86)
        case (.tori, .noGi):
            mat.baseColor = .init(tint: UIColor(red: 0.76, green: 0.82, blue: 0.90, alpha: 1))
            mat.roughness = .init(floatLiteral: 0.42)
            mat.metallic = .init(floatLiteral: 0.14)
        case (.uke, .noGi):
            mat.baseColor = .init(tint: UIColor(red: 0.16, green: 0.18, blue: 0.22, alpha: 1))
            mat.roughness = .init(floatLiteral: 0.44)
            mat.metallic = .init(floatLiteral: 0.12)
        }
        return mat
    }

    private func makePantsMaterial(outfit: OutfitMode) -> PhysicallyBasedMaterial {
        makeTopMaterial(outfit: outfit)
    }

    private func makeBeltMaterial(belt: BeltRank) -> PhysicallyBasedMaterial {
        var mat = PhysicallyBasedMaterial()
        let c = role == .tori ? belt.rgbComponents : (r: 0.14, g: 0.45, b: 0.92)
        mat.baseColor = .init(tint: UIColor(red: c.r, green: c.g, blue: c.b, alpha: 1))
        mat.roughness = .init(floatLiteral: 0.88)
        return mat
    }

    private func rad(_ deg: Float) -> Float { deg * .pi / 180.0 }

    private func quaternion(fromDegrees euler: SIMD3<Float>) -> simd_quatf {
        let qY = simd_quatf(angle: rad(euler.y), axis: [0, 1, 0])
        let qX = simd_quatf(angle: rad(euler.x), axis: [1, 0, 0])
        let qZ = simd_quatf(angle: rad(euler.z), axis: [0, 0, 1])
        return qY * qX * qZ
    }
}
#endif
