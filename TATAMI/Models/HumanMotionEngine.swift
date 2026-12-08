import Foundation
import simd

/// Cible anatomique sur le squelette d'Uke vers laquelle la main de Tori se verrouille
/// automatiquement par Cinématique Inverse analytique à 2 os (2-Bone Arm IK).
public enum AnatomicalGripTarget: String, Codable, Hashable {
    case ukeNeckFront
    case ukeHeadBack
    case ukeChestCenter
    case ukeLeftShoulder
    case ukeRightShoulder
    case ukeLeftWrist
    case ukeRightWrist
    case ukeLeftHip
    case ukeRightHip
    case ukeRightAnkle
}

public struct HandGripConstraint: Codable, Equatable, Hashable {
    public var leftTarget: AnatomicalGripTarget?
    public var leftWeight: Float
    public var rightTarget: AnatomicalGripTarget?
    public var rightWeight: Float

    public init(
        leftTarget: AnatomicalGripTarget? = nil,
        leftWeight: Float = 0,
        rightTarget: AnatomicalGripTarget? = nil,
        rightWeight: Float = 0
    ) {
        self.leftTarget = leftTarget
        self.leftWeight = leftWeight
        self.rightTarget = rightTarget
        self.rightWeight = rightWeight
    }
}

/// Moteur biomécanique de mouvement humain réaliste pour TATAMI :
/// 1. Spline cubique Hermite C1 continue (aucun arrêt robotique aux étapes intermédiaires)
/// 2. Chaîne cinétique organique (décalage Lead/Lag : tête → hanches → buste → membres)
/// 3. Latence réactive neuromusculaire d'Uke (Tori initie, Uke réagit ~90 ms après)
/// 4. Courbe de tempo athlétique JJB (préparation posée → entrée explosive → finition lourde)
/// 5. Micro-dynamique vitale (respiration thoracique indépendante, tension isométrique, regard actif)
/// 6. Cinématique Inverse analytique 2-os pour verrouiller réellement les mains sur les grips d'Uke
/// 7. Filtre ressort à amortissement critique pour une inertie organique sans à-coups à 120 Hz.
public enum HumanMotionEngine {

    private static let deg2rad: Float = .pi / 180.0
    private static let rad2deg: Float = 180.0 / .pi

    /// Évalue une posture biomécaniquement réaliste à `progress` ∈ [0, 1] et instant vivant `timeSec`.
    public static func sampleRealisticKeyframe(
        for technique: Technique,
        progress rawProgress: Float,
        timeSec: Double,
        mirrored: Bool = false,
        resolveCollisions: Bool = true
    ) -> GrapplingKeyframe {
        let phases = technique.phases
        guard phases.count >= 2 else {
            let base = phases.first?.keyframe ?? GrapplingKeyframe(tori: FighterPose(), uke: FighterPose())
            let m = mirrored ? base.mirrored() : base
            return resolveCollisions ? PhysicsCollisionSolver.resolve(m) : m
        }

        // 1. Courbe de tempo athlétique non-linéaire (préparation -> explosion -> finition contrôlée)
        let u = athleticTempoWarp(clamp(rawProgress, 0, 1))

        // 2. Chaîne cinétique Lead/Lag sur Tori (la tête et les hanches initient, les membres suivent)
        let uHead  = clamp(u + 0.032, 0, 1)
        let uCore  = clamp(u + 0.014, 0, 1)
        let uSpine = u
        let uArms  = clamp(u - 0.022, 0, 1)
        let uLegs  = clamp(u - 0.014, 0, 1)

        // 3. Latence réactive réaliste d'Uke (Tori provoque, Uke réagit avec inertie naturelle)
        let uUkeCore = clamp(u - 0.032, 0, 1)
        let uUkeLimb = clamp(u - 0.044, 0, 1)

        let toriPoses = phases.map { $0.keyframe.tori }
        let ukePoses  = phases.map { $0.keyframe.uke }

        var tori = composeKineticPose(
            poses: toriPoses,
            uCore: uCore, uSpine: uSpine, uHead: uHead, uArms: uArms, uLegs: uLegs
        )
        var uke = composeKineticPose(
            poses: ukePoses,
            uCore: uUkeCore, uSpine: uUkeCore, uHead: uUkeLimb, uArms: uUkeLimb, uLegs: uUkeLimb
        )

        // 4. Micro-dynamique vitale (respiration thoracique indépendante & tension de soumission)
        let t = Float(timeSec)
        let breathTori = sin(t * 2.15)
        let breathUke  = sin(t * 2.45 + 1.7)
        let tension = (technique.category == .submission && u > 0.76) ? ((u - 0.76) / 0.24) : 0

        tori.chest.x += breathTori * 1.4
        tori.leftShoulder.z -= breathTori * 0.8
        tori.rightShoulder.z += breathTori * 0.8
        tori.spine.y += sin(t * 1.05) * 0.7

        uke.chest.x += breathUke * 1.7
        uke.head.y += sin(t * 1.4 + 0.6) * (0.9 + tension * 2.2)
        uke.leftElbow = clamp(uke.leftElbow + tension * sin(t * 9.0) * 1.4, 6, 142)

        if mirrored {
            tori = tori.mirrored()
            uke = uke.mirrored()
        }

        // 5. Verrouillage des saisies par Cinématique Inverse analytique 2-os (Grip IK)
        let grip = defaultGripConstraint(for: technique.id, progress: u, mirrored: mirrored)
        applyGripIK(to: &tori, against: uke, constraint: grip)

        let result = GrapplingKeyframe(tori: tori, uke: uke)
        return resolveCollisions ? PhysicsCollisionSolver.resolve(result) : result
    }

    /// Filtre ressort temporel à amortissement critique (élimine toute saccade à 60–120 Hz).
    public static func smoothTemporal(
        current: GrapplingKeyframe,
        target: GrapplingKeyframe,
        deltaTime dt: Float,
        responsiveness: Float = 15.0
    ) -> GrapplingKeyframe {
        let alpha = 1.0 - exp(-responsiveness * clamp(dt, 0.001, 0.05))
        return current.interpolated(to: target, t: alpha)
    }

    // MARK: - Courbe de tempo athlétique & Spline C1 Catmull-Rom monotone
    private static func athleticTempoWarp(_ u: Float) -> Float {
        // Phase 0->1 plus posée, phase 1->2 (entrée/kuzushi) plus dynamique, phase 2->3 contrôle final
        let s = sin(u * .pi * 2.0)
        return clamp(u - 0.045 * s, 0, 1)
    }

    private static func composeKineticPose(
        poses: [FighterPose],
        uCore: Float, uSpine: Float, uHead: Float, uArms: Float, uLegs: Float
    ) -> FighterPose {
        let pCore  = sampleSpline(poses, at: uCore)
        let pSpine = sampleSpline(poses, at: uSpine)
        let pHead  = sampleSpline(poses, at: uHead)
        let pArms  = sampleSpline(poses, at: uArms)
        let pLegs  = sampleSpline(poses, at: uLegs)

        return FighterPose(
            rootPosition: pCore.rootPosition,
            rootRotation: pCore.rootRotation,
            spine: pSpine.spine,
            chest: pSpine.chest,
            head: pHead.head,
            leftShoulder: pArms.leftShoulder,
            leftElbow: pArms.leftElbow,
            rightShoulder: pArms.rightShoulder,
            rightElbow: pArms.rightElbow,
            leftHip: pLegs.leftHip,
            leftKnee: pLegs.leftKnee,
            leftAnkle: pLegs.leftAnkle,
            rightHip: pLegs.rightHip,
            rightKnee: pLegs.rightKnee,
            rightAnkle: pLegs.rightAnkle
        )
    }

    /// Interpolation Spline Cubique Catmull-Rom (C1 continue) sans arrêt mécanique aux keyframes.
    private static func sampleSpline(_ poses: [FighterPose], at u: Float) -> FighterPose {
        let n = poses.count
        let scaled = clamp(u, 0, 1) * Float(n - 1)
        let i1 = min(Int(floor(scaled)), n - 2)
        let t = scaled - Float(i1)
        let i0 = max(0, i1 - 1)
        let i2 = min(n - 1, i1 + 1)
        let i3 = min(n - 1, i1 + 2)

        let p0 = poses[i0], p1 = poses[i1], p2 = poses[i2], p3 = poses[i3]

        return FighterPose(
            rootPosition: cr3(p0.rootPosition, p1.rootPosition, p2.rootPosition, p3.rootPosition, t),
            rootRotation: crAng3(p0.rootRotation, p1.rootRotation, p2.rootRotation, p3.rootRotation, t),
            spine: crAng3(p0.spine, p1.spine, p2.spine, p3.spine, t),
            chest: crAng3(p0.chest, p1.chest, p2.chest, p3.chest, t),
            head: crAng3(p0.head, p1.head, p2.head, p3.head, t),
            leftShoulder: crAng3(p0.leftShoulder, p1.leftShoulder, p2.leftShoulder, p3.leftShoulder, t),
            leftElbow: crAng(p0.leftElbow, p1.leftElbow, p2.leftElbow, p3.leftElbow, t),
            rightShoulder: crAng3(p0.rightShoulder, p1.rightShoulder, p2.rightShoulder, p3.rightShoulder, t),
            rightElbow: crAng(p0.rightElbow, p1.rightElbow, p2.rightElbow, p3.rightElbow, t),
            leftHip: crAng3(p0.leftHip, p1.leftHip, p2.leftHip, p3.leftHip, t),
            leftKnee: crAng(p0.leftKnee, p1.leftKnee, p2.leftKnee, p3.leftKnee, t),
            leftAnkle: crAng(p0.leftAnkle, p1.leftAnkle, p2.leftAnkle, p3.leftAnkle, t),
            rightHip: crAng3(p0.rightHip, p1.rightHip, p2.rightHip, p3.rightHip, t),
            rightKnee: crAng(p0.rightKnee, p1.rightKnee, p2.rightKnee, p3.rightKnee, t),
            rightAnkle: crAng(p0.rightAnkle, p1.rightAnkle, p2.rightAnkle, p3.rightAnkle, t)
        )
    }

    private static func catmullRom(_ p0: Float, _ p1: Float, _ p2: Float, _ p3: Float, _ t: Float) -> Float {
        // Tension amortie (0.38) pour éviter tout dépassement tout en gardant une vélocité C1 fluide
        let m1 = (p2 - p0) * 0.38
        let m2 = (p3 - p1) * 0.38
        let t2 = t * t
        let t3 = t2 * t
        let h00 = 2 * t3 - 3 * t2 + 1
        let h10 = t3 - 2 * t2 + t
        let h01 = -2 * t3 + 3 * t2
        let h11 = t3 - t2
        return h00 * p1 + h10 * m1 + h01 * p2 + h11 * m2
    }

    private static func unwrap(_ ref: Float, _ val: Float) -> Float {
        var d = (val - ref).truncatingRemainder(dividingBy: 360)
        if d > 180 { d -= 360 }
        if d < -180 { d += 360 }
        return ref + d
    }

    private static func crAng(_ a0: Float, _ a1: Float, _ a2: Float, _ a3: Float, _ t: Float) -> Float {
        let u0 = unwrap(a1, a0)
        let u2 = unwrap(a1, a2)
        let u3 = unwrap(u2, a3)
        return catmullRom(u0, a1, u2, u3, t)
    }

    private static func cr3(_ a: SIMD3<Float>, _ b: SIMD3<Float>, _ c: SIMD3<Float>, _ d: SIMD3<Float>, _ t: Float) -> SIMD3<Float> {
        SIMD3<Float>(
            catmullRom(a.x, b.x, c.x, d.x, t),
            catmullRom(a.y, b.y, c.y, d.y, t),
            catmullRom(a.z, b.z, c.z, d.z, t)
        )
    }

    private static func crAng3(_ a: SIMD3<Float>, _ b: SIMD3<Float>, _ c: SIMD3<Float>, _ d: SIMD3<Float>, _ t: Float) -> SIMD3<Float> {
        SIMD3<Float>(
            crAng(a.x, b.x, c.x, d.x, t),
            crAng(a.y, b.y, c.y, d.y, t),
            crAng(a.z, b.z, c.z, d.z, t)
        )
    }

    // MARK: - 2-Bone Analytical Arm Grip IK
    private static func defaultGripConstraint(for id: String, progress u: Float, mirrored: Bool) -> HandGripConstraint {
        var c: HandGripConstraint
        switch id {
        case "rear-naked-choke":
            if u < 0.35 {
                c = HandGripConstraint(leftTarget: .ukeChestCenter, leftWeight: 0.72, rightTarget: .ukeChestCenter, rightWeight: 0.75)
            } else {
                c = HandGripConstraint(leftTarget: .ukeHeadBack, leftWeight: 0.78, rightTarget: .ukeNeckFront, rightWeight: 0.85)
            }
        case "armbar-closed-guard", "flying-armbar":
            c = HandGripConstraint(leftTarget: .ukeLeftWrist, leftWeight: 0.82, rightTarget: .ukeLeftWrist, rightWeight: 0.78)
        case "kimura-side-control":
            c = HandGripConstraint(leftTarget: .ukeRightWrist, leftWeight: 0.80, rightTarget: .ukeRightWrist, rightWeight: 0.72)
        case "triangle-choke":
            c = u < 0.55
                ? HandGripConstraint(leftTarget: .ukeRightWrist, leftWeight: 0.75, rightTarget: .ukeLeftWrist, rightWeight: 0.60)
                : HandGripConstraint(leftTarget: .ukeHeadBack, leftWeight: 0.72, rightTarget: .ukeHeadBack, rightWeight: 0.72)
        case "scissor-sweep":
            c = HandGripConstraint(leftTarget: .ukeNeckFront, leftWeight: 0.62, rightTarget: .ukeRightWrist, rightWeight: 0.68)
        case "cross-collar-choke":
            c = HandGripConstraint(leftTarget: .ukeNeckFront, leftWeight: 0.78, rightTarget: .ukeNeckFront, rightWeight: 0.78)
        case "inside-heel-hook":
            c = HandGripConstraint(leftTarget: .ukeRightAnkle, leftWeight: 0.80, rightTarget: .ukeRightAnkle, rightWeight: 0.80)
        default:
            c = HandGripConstraint()
        }
        if mirrored {
            return HandGripConstraint(
                leftTarget: flipTarget(c.rightTarget), leftWeight: c.rightWeight,
                rightTarget: flipTarget(c.leftTarget), rightWeight: c.leftWeight
            )
        }
        return c
    }

    private static func flipTarget(_ t: AnatomicalGripTarget?) -> AnatomicalGripTarget? {
        switch t {
        case .ukeLeftShoulder: return .ukeRightShoulder
        case .ukeRightShoulder: return .ukeLeftShoulder
        case .ukeLeftWrist: return .ukeRightWrist
        case .ukeRightWrist: return .ukeLeftWrist
        case .ukeLeftHip: return .ukeRightHip
        case .ukeRightHip: return .ukeLeftHip
        default: return t
        }
    }

    private static func applyGripIK(to tori: inout FighterPose, against uke: FighterPose, constraint: HandGripConstraint) {
        let uCaps = PhysicsCollisionSolver.buildCapsules(for: uke)
        func targetPos(_ t: AnatomicalGripTarget) -> SIMD3<Float>? {
            // Indices dans buildCapsules: 0 pelvis, 1 torso, 2 head, 3 uarm_L, 4 farm_L, 5 uarm_R, 6 farm_R, 7 thigh_L, 8 calf_L, 9 foot_L, 10 thigh_R, 11 calf_R, 12 foot_R
            guard uCaps.count >= 13 else { return nil }
            switch t {
            case .ukeNeckFront:     return simd_mix(uCaps[1].b, uCaps[2].a, SIMD3<Float>(repeating: 0.5))
            case .ukeHeadBack:      return uCaps[2].b
            case .ukeChestCenter:   return simd_mix(uCaps[1].a, uCaps[1].b, SIMD3<Float>(repeating: 0.65))
            case .ukeLeftShoulder:  return uCaps[3].a
            case .ukeRightShoulder: return uCaps[5].a
            case .ukeLeftWrist:     return uCaps[4].b
            case .ukeRightWrist:    return uCaps[6].b
            case .ukeLeftHip:       return uCaps[7].a
            case .ukeRightHip:      return uCaps[10].a
            case .ukeRightAnkle:    return uCaps[11].b
            }
        }

        if let lt = constraint.leftTarget, constraint.leftWeight > 0.05, let worldT = targetPos(lt) {
            solveSingleArmIK(pose: &tori, isLeft: true, worldTarget: worldT, weight: constraint.leftWeight)
        }
        if let rt = constraint.rightTarget, constraint.rightWeight > 0.05, let worldT = targetPos(rt) {
            solveSingleArmIK(pose: &tori, isLeft: false, worldTarget: worldT, weight: constraint.rightWeight)
        }
    }

    private static func solveSingleArmIK(
        pose: inout FighterPose,
        isLeft: Bool,
        worldTarget: SIMD3<Float>,
        weight: Float
    ) {
        let mPelvis = translation(pose.rootPosition) * eulerYXZ(pose.rootRotation)
        let mSpine  = mPelvis * translation([0, 0.09, 0]) * eulerYXZ(pose.spine)
        let mChest  = mSpine  * translation([0, 0.19, 0]) * eulerYXZ(pose.chest)
        let side: Float = isLeft ? -1 : 1
        let mShPar  = mChest * translation([side * 0.205, 0.21, 0])

        let invSh = simd_inverse(mShPar)
        let localT4 = invSh * SIMD4<Float>(worldTarget.x, worldTarget.y, worldTarget.z, 1)
        let localT = SIMD3<Float>(localT4.x, localT4.y, localT4.z)

        let l1: Float = 0.275
        let l2: Float = 0.275
        let dist = simd_length(localT)
        guard dist > 0.06, dist < 0.72 else { return }

        let d = clamp(dist, 0.08, l1 + l2 - 0.008)
        let cosEl = clamp((l1 * l1 + l2 * l2 - d * d) / (2 * l1 * l2), -1, 1)
        let targetElDeg = clamp((.pi - acos(cosEl)) * rad2deg, 8, 138)

        let dir = localT / dist
        let cosSh = clamp((l1 * l1 + d * d - l2 * l2) / (2 * l1 * d), -1, 1)
        let shOffAngle = acos(cosSh)

        // Direction naturelle du coude (vers l'extérieur et légèrement vers l'arrière/bas)
        let pole = simd_normalize(SIMD3<Float>(side * 0.85, -0.45, -0.35))
        var bendAxis = simd_cross(dir, pole)
        if simd_length(bendAxis) < 1e-4 { bendAxis = SIMD3<Float>(1, 0, 0) }
        bendAxis = simd_normalize(bendAxis)
        let perp = simd_normalize(simd_cross(bendAxis, dir))
        let upperDir = simd_normalize(dir * cos(shOffAngle) + perp * sin(shOffAngle))

        // Convertir direction bras supérieur (au repos = [0, -1, 0]) en angles Euler locaux (rx, rz)
        let targetRx = clamp(atan2(upperDir.z, -upperDir.y) * rad2deg, -160, 85)
        let targetRz = clamp(asin(clamp(upperDir.x, -0.98, 0.98)) * rad2deg, -105, 105)

        if isLeft {
            pose.leftShoulder.x += (targetRx - pose.leftShoulder.x) * weight
            pose.leftShoulder.z += (targetRz - pose.leftShoulder.z) * weight
            pose.leftElbow += (targetElDeg - pose.leftElbow) * weight
        } else {
            pose.rightShoulder.x += (targetRx - pose.rightShoulder.x) * weight
            pose.rightShoulder.z += (targetRz - pose.rightShoulder.z) * weight
            pose.rightElbow += (targetElDeg - pose.rightElbow) * weight
        }
    }

    private static func clamp(_ x: Float, _ lo: Float, _ hi: Float) -> Float { max(lo, min(hi, x)) }

    private static func translation(_ v: SIMD3<Float>) -> simd_float4x4 {
        var m = matrix_identity_float4x4
        m.columns.3 = SIMD4<Float>(v.x, v.y, v.z, 1)
        return m
    }

    private static func eulerYXZ(_ deg: SIMD3<Float>) -> simd_float4x4 {
        let rx = deg.x * deg2rad, ry = deg.y * deg2rad, rz = deg.z * deg2rad
        let cx = cos(rx), sx = sin(rx), cy = cos(ry), sy = sin(ry), cz = cos(rz), sz = sin(rz)
        let mY = simd_float4x4(columns: ([cy,0,-sy,0],[0,1,0,0],[sy,0,cy,0],[0,0,0,1]))
        let mX = simd_float4x4(columns: ([1,0,0,0],[0,cx,sx,0],[0,-sx,cx,0],[0,0,0,1]))
        let mZ = simd_float4x4(columns: ([cz,sz,0,0],[-sz,cz,0,0],[0,0,1,0],[0,0,0,1]))
        return mY * mX * mZ
    }
}
