import Foundation
import simd

public enum Discipline: String, CaseIterable, Codable, Identifiable, Hashable {
    case gi
    case noGi
    case both

    public var id: String { rawValue }

    public var label: String {
        switch self {
        case .gi: return "Gi"
        case .noGi: return "No-Gi"
        case .both: return "Gi & No-Gi"
        }
    }

    public func matches(filter: DisciplineFilter) -> Bool {
        switch filter {
        case .all: return true
        case .gi: return self == .gi || self == .both
        case .noGi: return self == .noGi || self == .both
        }
    }
}

public enum DisciplineFilter: String, CaseIterable, Identifiable {
    case all = "Tous"
    case gi = "Gi"
    case noGi = "No-Gi"

    public var id: String { rawValue }
}

public enum TechniqueCategory: String, CaseIterable, Codable, Identifiable, Hashable {
    case fundamentals = "Fondamentaux"
    case guardPosition = "Gardes"
    case guardPass = "Passages"
    case sweep = "Renversements"
    case submission = "Soumissions"
    case escape = "Échappements"
    case backControl = "Prise de Dos"
    case legLock = "Clés de Jambes"

    public var id: String { rawValue }

    public var sfSymbol: String {
        switch self {
        case .fundamentals: return "figure.martial.arts"
        case .guardPosition: return "shield.lefthalf.filled"
        case .guardPass: return "arrow.forward.circle.fill"
        case .sweep: return "arrow.triangle.2.circlepath"
        case .submission: return "bolt.circle.fill"
        case .escape: return "arrow.up.right.circle.fill"
        case .backControl: return "person.2.fill"
        case .legLock: return "figure.walk.motion"
        }
    }
}

public enum CameraPresetKind: String, CaseIterable, Codable, Identifiable, Hashable {
    case freeOrbit = "360° Libre"
    case overhead = "Aérien"
    case matLevel = "Ras du Sol"
    case gripsCloseUp = "Focus Grips"
    case leftProfile = "Profil"
    case toriPOV = "Vue Tori"

    public var id: String { rawValue }

    public var sfSymbol: String {
        switch self {
        case .freeOrbit: return "rotate.3d"
        case .overhead: return "viewfinder"
        case .matLevel: return "rectangle.bottomhalf.inset.filled"
        case .gripsCloseUp: return "hand.raised.fingers.spread"
        case .leftProfile: return "camera.aperture"
        case .toriPOV: return "eye"
        }
    }

    /// Coordonnées sphériques cibles (azimuth deg, elevation deg, distance mètres, hauteur cible Y).
    public var sphericalConfig: (azimuth: Float, elevation: Float, distance: Float, targetY: Float) {
        switch self {
        case .freeOrbit: return (36, 24, 3.05, 0.45)
        case .overhead: return (0, 78, 3.25, 0.30)
        case .matLevel: return (18, 7, 2.65, 0.32)
        case .gripsCloseUp: return (54, 18, 1.85, 0.50)
        case .leftProfile: return (90, 14, 2.90, 0.44)
        case .toriPOV: return (-145, 20, 2.35, 0.56)
        }
    }
}

public struct GripMarker: Codable, Equatable, Hashable, Identifiable {
    public var id: String
    public var label: String
    public var worldPosition: SIMD3<Float>
    public var isPrimary: Bool

    public init(id: String, label: String, worldPosition: SIMD3<Float>, isPrimary: Bool = true) {
        self.id = id
        self.label = label
        self.worldPosition = worldPosition
        self.isPrimary = isPrimary
    }
}

public struct ForceVector: Codable, Equatable, Hashable, Identifiable {
    public var id: String
    public var label: String
    public var origin: SIMD3<Float>
    public var direction: SIMD3<Float>
    public var intensity: Float

    public init(id: String, label: String, origin: SIMD3<Float>, direction: SIMD3<Float>, intensity: Float = 1.0) {
        self.id = id
        self.label = label
        self.origin = origin
        self.direction = direction
        self.intensity = intensity
    }
}

/// Étape pédagogique d'une technique, liée à une posture 3D précise et aux repères biomécaniques.
public struct TechniquePhase: Codable, Equatable, Hashable, Identifiable {
    public var id: String
    public var index: Int
    public var title: String
    public var instruction: String
    public var biomechanicalCue: String
    public var keyframe: GrapplingKeyframe
    public var grips: [GripMarker]
    public var forceVectors: [ForceVector]

    public init(
        id: String,
        index: Int,
        title: String,
        instruction: String,
        biomechanicalCue: String,
        keyframe: GrapplingKeyframe,
        grips: [GripMarker] = [],
        forceVectors: [ForceVector] = []
    ) {
        self.id = id
        self.index = index
        self.title = title
        self.instruction = instruction
        self.biomechanicalCue = biomechanicalCue
        self.keyframe = keyframe
        self.grips = grips
        self.forceVectors = forceVectors
    }
}

/// Référence vers un futur clip Motion Capture `.usdz` / `.reality` (pipeline Blender / Rokoko / Mixamo).
public struct MocapAssetReference: Codable, Equatable, Hashable {
    public var usdzFileName: String
    public var fps: Double
    public var durationSeconds: Double

    public init(usdzFileName: String, fps: Double = 60.0, durationSeconds: Double = 4.0) {
        self.usdzFileName = usdzFileName
        self.fps = fps
        self.durationSeconds = durationSeconds
    }
}

public struct Technique: Codable, Equatable, Hashable, Identifiable {
    public var id: String
    public var name: String
    public var japaneseName: String?
    public var belt: BeltRank
    public var difficulty: Int // 1 (très simple) à 10 (maîtrise élite)
    public var discipline: Discipline
    public var category: TechniqueCategory
    public var startingPosition: String
    public var endingPosition: String
    public var summary: String
    public var keyDetails: [String]
    public var commonMistakes: [String]
    public var counters: [String]
    public var followUps: [String]
    public var targetAnatomy: String
    public var recommendedCamera: CameraPresetKind
    public var mocapAsset: MocapAssetReference
    public var phases: [TechniquePhase]

    public init(
        id: String,
        name: String,
        japaneseName: String? = nil,
        belt: BeltRank,
        difficulty: Int,
        discipline: Discipline,
        category: TechniqueCategory,
        startingPosition: String,
        endingPosition: String,
        summary: String,
        keyDetails: [String],
        commonMistakes: [String],
        counters: [String],
        followUps: [String],
        targetAnatomy: String,
        recommendedCamera: CameraPresetKind = .freeOrbit,
        mocapAsset: MocapAssetReference,
        phases: [TechniquePhase]
    ) {
        self.id = id
        self.name = name
        self.japaneseName = japaneseName
        self.belt = belt
        self.difficulty = difficulty
        self.discipline = discipline
        self.category = category
        self.startingPosition = startingPosition
        self.endingPosition = endingPosition
        self.summary = summary
        self.keyDetails = keyDetails
        self.commonMistakes = commonMistakes
        self.counters = counters
        self.followUps = followUps
        self.targetAnatomy = targetAnatomy
        self.recommendedCamera = recommendedCamera
        self.mocapAsset = mocapAsset
        self.phases = phases
    }

    /// Calcule la posture interpolée à un instant normalisé `progress` ∈ [0, 1],
    /// avec résolution physique anti-collision temps réel activée par défaut.
    public func pose(at progress: Float, mirrored: Bool = false, resolveCollisions: Bool = true) -> GrapplingKeyframe {
        guard !phases.isEmpty else {
            return GrapplingKeyframe(tori: FighterPose(), uke: FighterPose())
        }
        let raw: GrapplingKeyframe
        if phases.count == 1 {
            let kf = phases[0].keyframe
            raw = mirrored ? kf.mirrored() : kf
        } else {
            let clamped = max(0, min(1, progress))
            let scaled = clamped * Float(phases.count - 1)
            let lowerIndex = min(Int(floor(scaled)), phases.count - 2)
            let localT = scaled - Float(lowerIndex)
            let interpolated = phases[lowerIndex].keyframe.interpolated(to: phases[lowerIndex + 1].keyframe, t: localT)
            raw = mirrored ? interpolated.mirrored() : interpolated
        }
        return resolveCollisions ? PhysicsCollisionSolver.resolve(raw) : raw
    }

    /// Retourne l'indice de phase actif pour une progression normalisée [0, 1].
    public func activePhaseIndex(at progress: Float) -> Int {
        guard !phases.isEmpty else { return 0 }
        let clamped = max(0, min(1, progress))
        let idx = Int(round(clamped * Float(phases.count - 1)))
        return max(0, min(phases.count - 1, idx))
    }
}
