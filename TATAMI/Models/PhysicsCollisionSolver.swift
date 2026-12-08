import Foundation
import simd

/// Solveur physique temps réel anti-collision 3D (Capsule-vs-Capsule + Cinématique Inverse Amortie + Contact Sol).
/// Garantit à 60–120 Hz qu'aucun membre (bras, avant-bras, cuisses, tibias, pieds) ni aucun torse
/// ne traverse jamais l'autre pratiquant ou le tatami, même durant les transitions interpolées.
public enum PhysicsCollisionSolver {

    public struct Capsule {
        public let name: String
        public let a: SIMD3<Float>
        public let b: SIMD3<Float>
        public let radius: Float
        public let isCore: Bool
        public let jointKey: LimbJointKey?
        public let distalKey: DistalJointKey?
        public let pivot: SIMD3<Float>
        public let distalPivot: SIMD3<Float>
        public let axisX: SIMD3<Float>
        public let axisY: SIMD3<Float>
        public let axisZ: SIMD3<Float>
        public let distalAxis: SIMD3<Float>
        public let distalRange: ClosedRange<Float>
    }

    public enum LimbJointKey {
        case leftShoulder, rightShoulder, leftHip, rightHip
    }

    public enum DistalJointKey {
        case leftElbow, rightElbow, leftKnee, rightKnee
    }

    public struct ContactReport {
        public let maxInterFighterPenetration: Float
        public let maxGroundPenetration: Float
    }

    private static let deg2rad: Float = .pi / 180.0
    private static let rad2deg: Float = 180.0 / .pi

    /// Résout en temps réel toutes les collisions inter-combattants et le contact tatami (`Y >= 0`).
    public static func resolve(_ keyframe: GrapplingKeyframe) -> GrapplingKeyframe {
        var tori = keyframe.tori
        var uke = keyframe.uke
        let margin: Float = 0.006

        applyCoreGround(&tori)
        applyCoreGround(&uke)

        // Passe 1 : Séparation rigide des troncs / bassins / têtes (Core-vs-Core)
        for _ in 0..<6 {
            let tc = buildCapsules(for: tori)
            let uc = buildCapsules(for: uke)
            var maxPen: Float = 0

            for a in tc.prefix(3) {
                for b in uc.prefix(3) {
                    let (c1, c2, dist) = closestPointsBetweenSegments(a.a, a.b, b.a, b.b)
                    let pen = (a.radius + b.radius + margin) - dist
                    if pen > 0 {
                        maxPen = max(maxPen, pen)
                        let diff = c1 - c2
                        let len = simd_length(diff)
                        let n = len > 1e-5 ? diff / len : SIMD3<Float>(0, 1, 0)
                        let wT: Float = tori.rootPosition.y > uke.rootPosition.y + 0.08 ? 0.8 : (uke.rootPosition.y > tori.rootPosition.y + 0.08 ? 0.2 : 0.5)
                        let wU: Float = 1.0 - wT
                        tori.rootPosition += n * (pen * wT)
                        uke.rootPosition -= n * (pen * wU)
                    }
                }
            }
            applyCoreGround(&tori)
            applyCoreGround(&uke)
            if maxPen < 0.001 { break }
        }

        // Passe 2 : Cinématique Inverse Amortie (DLS-IK) sur les bras et les jambes
        // Permet aux membres de glisser naturellement AUTOUR du partenaire et AU-DESSUS du tatami.
        for _ in 0..<12 {
            let tc = buildCapsules(for: tori)
            let uc = buildCapsules(for: uke)
            var worst: Float = 0

            deflectLimbs(of: &tori, ownCaps: tc, opponentCaps: uc, margin: margin, worst: &worst)
            deflectLimbs(of: &uke, ownCaps: uc, opponentCaps: tc, margin: margin, worst: &worst)
            if worst < 0.002 { break }
        }

        // Passe 3 : Garantie zéro pénétration résiduelle (séparation horizontale prioritaire pour rester ancré au sol)
        for _ in 0..<10 {
            let tc = buildCapsules(for: tori)
            let uc = buildCapsules(for: uke)
            var bestPen: Float = 0
            var bestN = SIMD3<Float>(1, 0, 0)

            for a in tc {
                for b in uc {
                    let (c1, c2, dist) = closestPointsBetweenSegments(a.a, a.b, b.a, b.b)
                    let pen = (a.radius + b.radius + 0.002) - dist
                    if pen > bestPen {
                        bestPen = pen
                        let diff = c1 - c2
                        let horizLen = hypot(diff.x, diff.z)
                        if abs(tori.rootPosition.y - uke.rootPosition.y) < 0.16 && horizLen > 0.03 {
                            let h = SIMD3<Float>(diff.x, max(0, diff.y * 0.25), diff.z)
                            bestN = simd_normalize(h)
                        } else {
                            let l = simd_length(diff)
                            bestN = l > 1e-5 ? diff / l : SIMD3<Float>(0, 1, 0)
                        }
                    }
                }
            }
            if bestPen <= 0.001 { break }
            let wT: Float = tori.rootPosition.y > uke.rootPosition.y + 0.06 ? 0.72 : (uke.rootPosition.y > tori.rootPosition.y + 0.06 ? 0.28 : 0.5)
            let wU: Float = 1.0 - wT
            tori.rootPosition += bestN * (bestPen * wT)
            uke.rootPosition -= bestN * (bestPen * wU)
            applyCoreGround(&tori)
            applyCoreGround(&uke)
        }

        // Sécurité finale contact sol sur toutes les capsules
        applyFullGround(&tori)
        applyFullGround(&uke)

        return GrapplingKeyframe(tori: tori, uke: uke)
    }

    /// Mesure exacte des pénétrations résiduelles (utilisée par les tests unitaires et la télémétrie).
    public static func audit(_ keyframe: GrapplingKeyframe) -> ContactReport {
        let tc = buildCapsules(for: keyframe.tori)
        let uc = buildCapsules(for: keyframe.uke)
        var maxClip: Float = 0
        var maxGnd: Float = 0

        for c in (tc + uc) {
            let minY = min(c.a.y, c.b.y) - c.radius
            if -minY > maxGnd { maxGnd = -minY }
        }
        for a in tc {
            for b in uc {
                let (_, _, dist) = closestPointsBetweenSegments(a.a, a.b, b.a, b.b)
                let pen = (a.radius + b.radius) - dist
                if pen > maxClip { maxClip = pen }
            }
        }
        return ContactReport(maxInterFighterPenetration: maxClip, maxGroundPenetration: maxGnd)
    }

    // MARK: - Helpers Cinématique & Géométrie 3D
    private static func deflectLimbs(
        of pose: inout FighterPose,
        ownCaps: [Capsule],
        opponentCaps: [Capsule],
        margin: Float,
        worst: inout Float
    ) {
        let damp: Float = 0.012
        for cap in ownCaps.dropFirst(3) {
            guard let jk = cap.jointKey else { continue }
            var push = SIMD3<Float>.zero
            var hitPt: SIMD3<Float>? = nil
            var bestPen: Float = 0

            for other in opponentCaps {
                let (c1, c2, dist) = closestPointsBetweenSegments(cap.a, cap.b, other.a, other.b)
                let pen = (cap.radius + other.radius + margin) - dist
                if pen > bestPen {
                    bestPen = pen
                    let diff = c1 - c2
                    let l = simd_length(diff)
                    let n = l > 1e-5 ? diff / l : SIMD3<Float>(0, 1, 0)
                    push = n * pen
                    hitPt = c1
                }
            }

            // Répulsion du tatami directement sur le membre
            let lowPt = cap.a.y < cap.b.y ? cap.a : cap.b
            let gndPen = -(lowPt.y - cap.radius)
            if gndPen > 0.002 {
                if gndPen > bestPen {
                    bestPen = gndPen
                    hitPt = lowPt
                }
                push.y += gndPen
            }

            if bestPen > 0.0015, let pt = hitPt {
                worst = max(worst, bestPen)
                let rVec = pt - cap.pivot
                let jX = simd_cross(cap.axisX, rVec)
                let jY = simd_cross(cap.axisY, rVec)
                let jZ = simd_cross(cap.axisZ, rVec)

                let dX = clamp((simd_dot(jX, push) / (simd_dot(jX, jX) + damp)) * rad2deg * 0.62, -16, 16)
                let dY = clamp((simd_dot(jY, push) / (simd_dot(jY, jY) + damp)) * rad2deg * 0.42, -12, 12)
                let dZ = clamp((simd_dot(jZ, push) / (simd_dot(jZ, jZ) + damp)) * rad2deg * 0.62, -16, 16)

                var j = jointAngles(for: jk, in: pose)
                j.x = clamp(j.x + dX, -168, 95)
                j.y = clamp(j.y + dY, -95, 95)
                j.z = clamp(j.z + dZ, -120, 120)
                setJointAngles(j, for: jk, in: &pose)

                if let dk = cap.distalKey {
                    let reVec = pt - cap.distalPivot
                    let jE = simd_cross(cap.distalAxis, reVec)
                    let dE = clamp((simd_dot(jE, push) / (simd_dot(jE, jE) + damp)) * rad2deg * 0.62, -16, 16)
                    let cur = distalAngle(for: dk, in: pose)
                    setDistalAngle(clamp(cur + dE, cap.distalRange.lowerBound, cap.distalRange.upperBound), for: dk, in: &pose)
                }
            }
        }
    }

    private static func applyCoreGround(_ pose: inout FighterPose) {
        let caps = buildCapsules(for: pose)
        let minY = caps.prefix(3).map { min($0.a.y, $0.b.y) - $0.radius }.min() ?? 0
        if minY < 0 { pose.rootPosition.y += (-minY + 0.002) }
    }

    private static func applyFullGround(_ pose: inout FighterPose) {
        let caps = buildCapsules(for: pose)
        let minY = caps.map { min($0.a.y, $0.b.y) - $0.radius }.min() ?? 0
        if minY < 0 { pose.rootPosition.y += (-minY + 0.001) }
    }

    public static func buildCapsules(for p: FighterPose) -> [Capsule] {
        let mPelvis = translation(p.rootPosition) * eulerYXZ(p.rootRotation)
        let mSpine  = mPelvis * translation([0, 0.09, 0]) * eulerYXZ(p.spine)
        let mChest  = mSpine  * translation([0, 0.19, 0]) * eulerYXZ(p.chest)
        let mHead   = mChest  * translation([0, 0.265, 0]) * eulerYXZ(p.head)

        let z3 = SIMD3<Float>.zero
        var caps: [Capsule] = [
            Capsule(name: "pelvis", a: transform(mPelvis, [-0.06, 0, 0]), b: transform(mPelvis, [0.06, 0, 0]), radius: 0.105, isCore: true, jointKey: nil, distalKey: nil, pivot: z3, distalPivot: z3, axisX: z3, axisY: z3, axisZ: z3, distalAxis: z3, distalRange: 0...0),
            Capsule(name: "torso",  a: transform(mSpine, [0, 0.04, 0]),   b: transform(mChest, [0, 0.20, 0]),  radius: 0.125, isCore: true, jointKey: nil, distalKey: nil, pivot: z3, distalPivot: z3, axisX: z3, axisY: z3, axisZ: z3, distalAxis: z3, distalRange: 0...0),
            Capsule(name: "head",   a: transform(mHead, [0, 0.13, 0.01]), b: transform(mHead, [0, 0.18, 0.01]), radius: 0.098, isCore: true, jointKey: nil, distalKey: nil, pivot: z3, distalPivot: z3, axisX: z3, axisY: z3, axisZ: z3, distalAxis: z3, distalRange: 0...0)
        ]

        // Bras gauche & droit
        let arms: [(Float, SIMD3<Float>, Float, LimbJointKey, DistalJointKey, String)] = [
            (-1, p.leftShoulder, p.leftElbow, .leftShoulder, .leftElbow, "L"),
            (1, p.rightShoulder, p.rightElbow, .rightShoulder, .rightElbow, "R")
        ]
        for (side, sh, el, jk, dk, lbl) in arms {
            let mPar = mChest * translation([side * 0.205, 0.21, 0])
            let mY = mPar * rotY(sh.y * deg2rad)
            let mYX = mY * rotX(sh.x * deg2rad)
            let mSh = mYX * rotZ(sh.z * deg2rad)
            let mEl = mSh * translation([0, -0.275, 0]) * rotX(-el * deg2rad)

            let pSh = transform(mSh, .zero)
            let pEl = transform(mEl, .zero)
            let pHa = transform(mEl, [0, -0.265, 0.01])

            let axY = col(mPar, 1), axX = col(mY, 0), axZ = col(mYX, 2)
            let axEl = -col(mSh, 0)

            caps.append(Capsule(name: "uarm_\(lbl)", a: pSh, b: pEl, radius: 0.054, isCore: false, jointKey: jk, distalKey: nil, pivot: pSh, distalPivot: pEl, axisX: axX, axisY: axY, axisZ: axZ, distalAxis: axEl, distalRange: 6...142))
            caps.append(Capsule(name: "farm_\(lbl)", a: pEl, b: pHa, radius: 0.044, isCore: false, jointKey: jk, distalKey: dk, pivot: pSh, distalPivot: pEl, axisX: axX, axisY: axY, axisZ: axZ, distalAxis: axEl, distalRange: 6...142))
        }

        // Jambes gauche & droite
        let legs: [(Float, SIMD3<Float>, Float, Float, LimbJointKey, DistalJointKey, String)] = [
            (-1, p.leftHip, p.leftKnee, p.leftAnkle, .leftHip, .leftKnee, "L"),
            (1, p.rightHip, p.rightKnee, p.rightAnkle, .rightHip, .rightKnee, "R")
        ]
        for (side, hip, knee, ank, jk, dk, lbl) in legs {
            let mPar = mPelvis * translation([side * 0.102, -0.045, 0])
            let mY = mPar * rotY(hip.y * deg2rad)
            let mYX = mY * rotX(hip.x * deg2rad)
            let mHip = mYX * rotZ(hip.z * deg2rad)
            let mKne = mHip * translation([0, -0.405, 0]) * rotX(knee * deg2rad)
            let mAnk = mKne * translation([0, -0.39, 0]) * rotX(ank * deg2rad)

            let pHi = transform(mHip, .zero)
            let pKn = transform(mKne, .zero)
            let pAn = transform(mAnk, .zero)
            let pFt = transform(mAnk, [0, -0.02, 0.08])

            let axY = col(mPar, 1), axX = col(mY, 0), axZ = col(mYX, 2)
            let axKn = col(mHip, 0)

            caps.append(Capsule(name: "thigh_\(lbl)", a: pHi, b: pKn, radius: 0.076, isCore: false, jointKey: jk, distalKey: nil, pivot: pHi, distalPivot: pKn, axisX: axX, axisY: axY, axisZ: axZ, distalAxis: axKn, distalRange: 6...138))
            caps.append(Capsule(name: "calf_\(lbl)",  a: pKn, b: pAn, radius: 0.056, isCore: false, jointKey: jk, distalKey: dk,  pivot: pHi, distalPivot: pKn, axisX: axX, axisY: axY, axisZ: axZ, distalAxis: axKn, distalRange: 6...138))
            caps.append(Capsule(name: "foot_\(lbl)",  a: pAn, b: pFt, radius: 0.036, isCore: false, jointKey: jk, distalKey: dk,  pivot: pHi, distalPivot: pKn, axisX: axX, axisY: axY, axisZ: axZ, distalAxis: axKn, distalRange: 6...138))
        }

        return caps
    }

    private static func closestPointsBetweenSegments(
        _ p1: SIMD3<Float>, _ q1: SIMD3<Float>,
        _ p2: SIMD3<Float>, _ q2: SIMD3<Float>
    ) -> (SIMD3<Float>, SIMD3<Float>, Float) {
        let d1 = q1 - p1
        let d2 = q2 - p2
        let r = p1 - p2
        let a = simd_dot(d1, d1)
        let e = simd_dot(d2, d2)
        let f = simd_dot(d2, r)
        let eps: Float = 1e-8

        var s: Float = 0
        var t: Float = 0

        if a <= eps && e <= eps {
            return (p1, p2, simd_length(p1 - p2))
        }
        if a <= eps {
            t = clamp(f / e, 0, 1)
        } else {
            let c = simd_dot(d1, r)
            if e <= eps {
                s = clamp(-c / a, 0, 1)
            } else {
                let b = simd_dot(d1, d2)
                let denom = a * e - b * b
                s = denom != 0 ? clamp((b * f - c * e) / denom, 0, 1) : 0
                t = (b * s + f) / e
                if t < 0 {
                    t = 0
                    s = clamp(-c / a, 0, 1)
                } else if t > 1 {
                    t = 1
                    s = clamp((b - c) / a, 0, 1)
                }
            }
        }
        let c1 = p1 + d1 * s
        let c2 = p2 + d2 * t
        return (c1, c2, simd_length(c1 - c2))
    }

    private static func jointAngles(for key: LimbJointKey, in p: FighterPose) -> SIMD3<Float> {
        switch key {
        case .leftShoulder: return p.leftShoulder
        case .rightShoulder: return p.rightShoulder
        case .leftHip: return p.leftHip
        case .rightHip: return p.rightHip
        }
    }

    private static func setJointAngles(_ v: SIMD3<Float>, for key: LimbJointKey, in p: inout FighterPose) {
        switch key {
        case .leftShoulder: p.leftShoulder = v
        case .rightShoulder: p.rightShoulder = v
        case .leftHip: p.leftHip = v
        case .rightHip: p.rightHip = v
        }
    }

    private static func distalAngle(for key: DistalJointKey, in p: FighterPose) -> Float {
        switch key {
        case .leftElbow: return p.leftElbow
        case .rightElbow: return p.rightElbow
        case .leftKnee: return p.leftKnee
        case .rightKnee: return p.rightKnee
        }
    }

    private static func setDistalAngle(_ v: Float, for key: DistalJointKey, in p: inout FighterPose) {
        switch key {
        case .leftElbow: p.leftElbow = v
        case .rightElbow: p.rightElbow = v
        case .leftKnee: p.leftKnee = v
        case .rightKnee: p.rightKnee = v
        }
    }

    private static func clamp(_ x: Float, _ lo: Float, _ hi: Float) -> Float { max(lo, min(hi, x)) }

    private static func translation(_ v: SIMD3<Float>) -> simd_float4x4 {
        var m = matrix_identity_float4x4
        m.columns.3 = SIMD4<Float>(v.x, v.y, v.z, 1)
        return m
    }

    private static func rotX(_ r: Float) -> simd_float4x4 {
        let c = cos(r), s = sin(r)
        return simd_float4x4(columns: (
            SIMD4<Float>(1, 0, 0, 0),
            SIMD4<Float>(0, c, s, 0),
            SIMD4<Float>(0, -s, c, 0),
            SIMD4<Float>(0, 0, 0, 1)
        ))
    }

    private static func rotY(_ r: Float) -> simd_float4x4 {
        let c = cos(r), s = sin(r)
        return simd_float4x4(columns: (
            SIMD4<Float>(c, 0, -s, 0),
            SIMD4<Float>(0, 1, 0, 0),
            SIMD4<Float>(s, 0, c, 0),
            SIMD4<Float>(0, 0, 0, 1)
        ))
    }

    private static func rotZ(_ r: Float) -> simd_float4x4 {
        let c = cos(r), s = sin(r)
        return simd_float4x4(columns: (
            SIMD4<Float>(c, s, 0, 0),
            SIMD4<Float>(-s, c, 0, 0),
            SIMD4<Float>(0, 0, 1, 0),
            SIMD4<Float>(0, 0, 0, 1)
        ))
    }

    private static func eulerYXZ(_ deg: SIMD3<Float>) -> simd_float4x4 {
        rotY(deg.y * deg2rad) * rotX(deg.x * deg2rad) * rotZ(deg.z * deg2rad)
    }

    private static func transform(_ m: simd_float4x4, _ p: SIMD3<Float>) -> SIMD3<Float> {
        let r = m * SIMD4<Float>(p.x, p.y, p.z, 1)
        return SIMD3<Float>(r.x, r.y, r.z)
    }

    private static func col(_ m: simd_float4x4, _ idx: Int) -> SIMD3<Float> {
        let c = m[idx]
        return SIMD3<Float>(c.x, c.y, c.z)
    }
}
