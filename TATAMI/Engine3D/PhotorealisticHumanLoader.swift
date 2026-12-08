import Foundation
import simd
#if canImport(RealityKit)
import RealityKit

/// Chargeur et retargeter temps réel pour personnages humains photoréalistes (.usdz / .reality)
/// issus de MetaHuman (Unreal), Character Creator 4, Blender Human Generator, MakeHuman ou Mixamo.
///
/// Permet de brancher un double numérique humain ultra-réaliste (peau SSS, pores, cheveux,
/// mains articulées, kimono simulé) directement sur notre moteur `FighterPose` + `PhysicsCollisionSolver`
/// afin que TOUTES les techniques (Blanche → Noire) animent automatiquement ce personnage sans clipping.
@MainActor
public final class PhotorealisticHumanLoader {
    public static let shared = PhotorealisticHumanLoader()

    /// Noms de joints standards Apple ARKit / RealityKit (`SkeletonResource`) & Mixamo / Blender.
    public struct JointMapping {
        public var hips: [String]          = ["hips_joint", "mixamorig:Hips", "pelvis", "Hips"]
        public var spine: [String]         = ["spine_3_joint", "mixamorig:Spine", "spine_01", "Spine"]
        public var chest: [String]         = ["spine_6_joint", "mixamorig:Spine2", "spine_03", "Chest"]
        public var head: [String]          = ["head_joint", "mixamorig:Head", "head", "Head"]
        public var leftShoulder: [String]  = ["left_shoulder_1_joint", "mixamorig:LeftArm", "upperarm_l", "LeftArm"]
        public var leftElbow: [String]     = ["left_forearm_joint", "mixamorig:LeftForeArm", "lowerarm_l", "LeftForeArm"]
        public var rightShoulder: [String] = ["right_shoulder_1_joint", "mixamorig:RightArm", "upperarm_r", "RightArm"]
        public var rightElbow: [String]    = ["right_forearm_joint", "mixamorig:RightForeArm", "lowerarm_r", "RightForeArm"]
        public var leftHip: [String]       = ["left_upLeg_joint", "mixamorig:LeftUpLeg", "thigh_l", "LeftUpLeg"]
        public var leftKnee: [String]      = ["left_leg_joint", "mixamorig:LeftLeg", "calf_l", "LeftLeg"]
        public var leftAnkle: [String]     = ["left_foot_joint", "mixamorig:LeftFoot", "foot_l", "LeftFoot"]
        public var rightHip: [String]      = ["right_upLeg_joint", "mixamorig:RightUpLeg", "thigh_r", "RightUpLeg"]
        public var rightKnee: [String]     = ["right_leg_joint", "mixamorig:RightLeg", "calf_r", "RightLeg"]
        public var rightAnkle: [String]    = ["right_foot_joint", "mixamorig:RightFoot", "foot_r", "RightFoot"]

        public init() {}
    }

    public final class BoundHumanCharacter {
        public let rootEntity: Entity
        public let modelEntity: ModelEntity
        private let jointIndexMap: [String: Int]
        private var restTransforms: [Transform]

        init(root: Entity, model: ModelEntity, mapping: JointMapping) {
            self.rootEntity = root
            self.modelEntity = model
            let names = model.jointNames
            var map: [String: Int] = [:]
            func bind(_ key: String, candidates: [String]) {
                for cand in candidates {
                    if let idx = names.firstIndex(where: { $0.lowercased().contains(cand.lowercased()) }) {
                        map[key] = idx
                        return
                    }
                }
            }
            bind("hips", candidates: mapping.hips)
            bind("spine", candidates: mapping.spine)
            bind("chest", candidates: mapping.chest)
            bind("head", candidates: mapping.head)
            bind("ls", candidates: mapping.leftShoulder)
            bind("le", candidates: mapping.leftElbow)
            bind("rs", candidates: mapping.rightShoulder)
            bind("re", candidates: mapping.rightElbow)
            bind("lh", candidates: mapping.leftHip)
            bind("lk", candidates: mapping.leftKnee)
            bind("la", candidates: mapping.leftAnkle)
            bind("rh", candidates: mapping.rightHip)
            bind("rk", candidates: mapping.rightKnee)
            bind("ra", candidates: mapping.rightAnkle)

            self.jointIndexMap = map
            self.restTransforms = model.jointTransforms
        }

        /// Applique en temps réel une posture résolue par `PhysicsCollisionSolver` au squelette USDZ humain.
        public func apply(pose: FighterPose) {
            rootEntity.position = pose.rootPosition
            rootEntity.orientation = quatYXZ(pose.rootRotation)

            var transforms = restTransforms
            func setRot(_ key: String, _ q: simd_quatf) {
                guard let idx = jointIndexMap[key], transforms.indices.contains(idx) else { return }
                transforms[idx].rotation = restTransforms[idx].rotation * q
            }

            setRot("spine", quatYXZ(pose.spine))
            setRot("chest", quatYXZ(pose.chest))
            setRot("head", quatYXZ(pose.head))
            setRot("ls", quatYXZ(pose.leftShoulder))
            setRot("le", simd_quatf(angle: rad(-pose.leftElbow), axis: [1, 0, 0]))
            setRot("rs", quatYXZ(pose.rightShoulder))
            setRot("re", simd_quatf(angle: rad(-pose.rightElbow), axis: [1, 0, 0]))
            setRot("lh", quatYXZ(pose.leftHip))
            setRot("lk", simd_quatf(angle: rad(pose.leftKnee), axis: [1, 0, 0]))
            setRot("la", simd_quatf(angle: rad(pose.leftAnkle), axis: [1, 0, 0]))
            setRot("rh", quatYXZ(pose.rightHip))
            setRot("rk", simd_quatf(angle: rad(pose.rightKnee), axis: [1, 0, 0]))
            setRot("ra", simd_quatf(angle: rad(pose.rightAnkle), axis: [1, 0, 0]))

            modelEntity.jointTransforms = transforms
        }

        private func rad(_ deg: Float) -> Float { deg * .pi / 180.0 }
        private func quatYXZ(_ e: SIMD3<Float>) -> simd_quatf {
            simd_quatf(angle: rad(e.y), axis: [0, 1, 0]) *
            simd_quatf(angle: rad(e.x), axis: [1, 0, 0]) *
            simd_quatf(angle: rad(e.z), axis: [0, 0, 1])
        }
    }

    private init() {}

    /// Charge un athlète humain photoréaliste `.usdz` (ex: `tori_gi_human.usdz` ou `uke_nogi_human.usdz`)
    /// s'il est présent dans le bundle de l'application, et retourne un personnage déjà bindé au rig JJB.
    public func loadCharacterIfAvailable(
        named fileName: String,
        mapping: JointMapping = JointMapping()
    ) async -> BoundHumanCharacter? {
        let base = (fileName as NSString).deletingPathExtension
        let ext = (fileName as NSString).pathExtension
        guard Bundle.main.url(forResource: base, withExtension: ext.isEmpty ? "usdz" : ext) != nil else {
            return nil
        }
        do {
            let root = try await Entity.load(named: fileName)
            guard let skinnedModel = findSkinnedModel(in: root) else { return nil }
            return BoundHumanCharacter(root: root, model: skinnedModel, mapping: mapping)
        } catch {
            return nil
        }
    }

    private func findSkinnedModel(in entity: Entity) -> ModelEntity? {
        if let model = entity as? ModelEntity, !model.jointNames.isEmpty {
            return model
        }
        for child in entity.children {
            if let found = findSkinnedModel(in: child) { return found }
        }
        return nil
    }
}
#endif
