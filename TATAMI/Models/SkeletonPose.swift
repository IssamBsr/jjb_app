import Foundation
import simd

/// Représente une posture 3D complète pour un pratiquant articulé (22 points anatomiques).
/// Les rotations sont exprimées en degrés autour des axes locaux (X: flexion/extension, Y: torsion, Z: inclinaison latérale).
public struct FighterPose: Codable, Equatable, Hashable {
    /// Position du bassin (pelvis) dans le repère monde du tatami (mètres, Y = hauteur au-dessus du sol).
    public var rootPosition: SIMD3<Float>
    /// Orientation globale du bassin (pitch X, yaw Y, roll Z) en degrés.
    public var rootRotation: SIMD3<Float>

    // Tronc & tête
    public var spine: SIMD3<Float>
    public var chest: SIMD3<Float>
    public var head: SIMD3<Float>

    // Bras gauche
    public var leftShoulder: SIMD3<Float>
    public var leftElbow: Float
    // Bras droit
    public var rightShoulder: SIMD3<Float>
    public var rightElbow: Float

    // Jambe gauche
    public var leftHip: SIMD3<Float>
    public var leftKnee: Float
    public var leftAnkle: Float
    // Jambe droite
    public var rightHip: SIMD3<Float>
    public var rightKnee: Float
    public var rightAnkle: Float

    public init(
        rootPosition: SIMD3<Float> = SIMD3<Float>(0, 0.92, 0),
        rootRotation: SIMD3<Float> = .zero,
        spine: SIMD3<Float> = .zero,
        chest: SIMD3<Float> = .zero,
        head: SIMD3<Float> = .zero,
        leftShoulder: SIMD3<Float> = SIMD3<Float>(0, 0, -14),
        leftElbow: Float = 16,
        rightShoulder: SIMD3<Float> = SIMD3<Float>(0, 0, 14),
        rightElbow: Float = 16,
        leftHip: SIMD3<Float> = .zero,
        leftKnee: Float = 6,
        leftAnkle: Float = 0,
        rightHip: SIMD3<Float> = .zero,
        rightKnee: Float = 6,
        rightAnkle: Float = 0
    ) {
        self.rootPosition = rootPosition
        self.rootRotation = rootRotation
        self.spine = spine
        self.chest = chest
        self.head = head
        self.leftShoulder = leftShoulder
        self.leftElbow = leftElbow
        self.rightShoulder = rightShoulder
        self.rightElbow = rightElbow
        self.leftHip = leftHip
        self.leftKnee = leftKnee
        self.leftAnkle = leftAnkle
        self.rightHip = rightHip
        self.rightKnee = rightKnee
        self.rightAnkle = rightAnkle
    }

    /// Interpolation cubique lissée entre deux postures anatomiques.
    public func interpolated(to target: FighterPose, t rawT: Float) -> FighterPose {
        let clamped = max(0, min(1, rawT))
        // Courbe Smoothstep Apple-like pour des transitions organiques sans à-coups
        let t = clamped * clamped * (3 - 2 * clamped)
        return FighterPose(
            rootPosition: mix(rootPosition, target.rootPosition, t: t),
            rootRotation: Self.lerpAngles(rootRotation, target.rootRotation, t: t),
            spine: Self.lerpAngles(spine, target.spine, t: t),
            chest: Self.lerpAngles(chest, target.chest, t: t),
            head: Self.lerpAngles(head, target.head, t: t),
            leftShoulder: Self.lerpAngles(leftShoulder, target.leftShoulder, t: t),
            leftElbow: Self.lerpAngle(leftElbow, target.leftElbow, t: t),
            rightShoulder: Self.lerpAngles(rightShoulder, target.rightShoulder, t: t),
            rightElbow: Self.lerpAngle(rightElbow, target.rightElbow, t: t),
            leftHip: Self.lerpAngles(leftHip, target.leftHip, t: t),
            leftKnee: Self.lerpAngle(leftKnee, target.leftKnee, t: t),
            leftAnkle: Self.lerpAngle(leftAnkle, target.leftAnkle, t: t),
            rightHip: Self.lerpAngles(rightHip, target.rightHip, t: t),
            rightKnee: Self.lerpAngle(rightKnee, target.rightKnee, t: t),
            rightAnkle: Self.lerpAngle(rightAnkle, target.rightAnkle, t: t)
        )
    }

    /// Retourne la posture en miroir gauche/droite (pratique ambidextre indispensable en JJB).
    public func mirrored() -> FighterPose {
        func flipYZ(_ v: SIMD3<Float>) -> SIMD3<Float> {
            SIMD3<Float>(v.x, -v.y, -v.z)
        }
        return FighterPose(
            rootPosition: SIMD3<Float>(-rootPosition.x, rootPosition.y, rootPosition.z),
            rootRotation: flipYZ(rootRotation),
            spine: flipYZ(spine),
            chest: flipYZ(chest),
            head: flipYZ(head),
            leftShoulder: flipYZ(rightShoulder),
            leftElbow: rightElbow,
            rightShoulder: flipYZ(leftShoulder),
            rightElbow: leftElbow,
            leftHip: flipYZ(rightHip),
            leftKnee: rightKnee,
            leftAnkle: rightAnkle,
            rightHip: flipYZ(leftHip),
            rightKnee: leftKnee,
            rightAnkle: leftAnkle
        )
    }

    private static func lerpAngle(_ a: Float, _ b: Float, t: Float) -> Float {
        var delta = (b - a).truncatingRemainder(dividingBy: 360)
        if delta > 180 { delta -= 360 }
        if delta < -180 { delta += 360 }
        return a + delta * t
    }

    private static func lerpAngles(_ a: SIMD3<Float>, _ b: SIMD3<Float>, t: Float) -> SIMD3<Float> {
        SIMD3<Float>(
            lerpAngle(a.x, b.x, t: t),
            lerpAngle(a.y, b.y, t: t),
            lerpAngle(a.z, b.z, t: t)
        )
    }
}

/// Paire de postures synchronisées pour Tori (attaquant) et Uke (partenaire).
public struct GrapplingKeyframe: Codable, Equatable, Hashable {
    public var tori: FighterPose
    public var uke: FighterPose

    public init(tori: FighterPose, uke: FighterPose) {
        self.tori = tori
        self.uke = uke
    }

    public func interpolated(to next: GrapplingKeyframe, t: Float) -> GrapplingKeyframe {
        GrapplingKeyframe(
            tori: tori.interpolated(to: next.tori, t: t),
            uke: uke.interpolated(to: next.uke, t: t)
        )
    }

    public func mirrored() -> GrapplingKeyframe {
        GrapplingKeyframe(tori: tori.mirrored(), uke: uke.mirrored())
    }
}
