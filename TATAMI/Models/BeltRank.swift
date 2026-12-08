import Foundation
#if canImport(SwiftUI)
import SwiftUI
#endif

/// Représente les 5 grades officiels IBJJF du Jiu-Jitsu Brésilien,
/// de la ceinture blanche (fondamentaux) à la ceinture noire (maîtrise).
public enum BeltRank: String, CaseIterable, Codable, Identifiable, Comparable, Hashable {
    case white
    case blue
    case purple
    case brown
    case black

    public var id: String { rawValue }

    public var order: Int {
        switch self {
        case .white: return 0
        case .blue: return 1
        case .purple: return 2
        case .brown: return 3
        case .black: return 4
        }
    }

    public var displayName: String {
        switch self {
        case .white: return "Ceinture Blanche"
        case .blue: return "Ceinture Bleue"
        case .purple: return "Ceinture Violette"
        case .brown: return "Ceinture Marron"
        case .black: return "Ceinture Noire"
        }
    }

    public var shortName: String {
        switch self {
        case .white: return "Blanche"
        case .blue: return "Bleue"
        case .purple: return "Violette"
        case .brown: return "Marron"
        case .black: return "Noire"
        }
    }

    public var subtitle: String {
        switch self {
        case .white: return "Survie, postures & fondamentaux"
        case .blue: return "Gardes actives, passages & enchaînements"
        case .purple: return "Transitions fluides, angles & pièges"
        case .brown: return "Inversions, clés de jambes & haute pression"
        case .black: return "Systèmes dynamiques & maîtrise absolue"
        }
    }

    public var difficultyRange: ClosedRange<Int> {
        switch self {
        case .white: return 1...3
        case .blue: return 4...5
        case .purple: return 6...7
        case .brown: return 8...9
        case .black: return 9...10
        }
    }

    /// Valeurs RGB normalisées [0, 1] utilisées aussi bien par SwiftUI que par le moteur PBR RealityKit.
    public var rgbComponents: (r: Double, g: Double, b: Double) {
        switch self {
        case .white: return (0.93, 0.94, 0.96)
        case .blue: return (0.14, 0.45, 0.92)
        case .purple: return (0.48, 0.25, 0.78)
        case .brown: return (0.46, 0.27, 0.16)
        case .black: return (0.10, 0.11, 0.13)
        }
    }

    /// Couleur de la barrette (manchon) sur la ceinture (rouge pour ceinture noire, noir sinon).
    public var barRgbComponents: (r: Double, g: Double, b: Double) {
        switch self {
        case .black: return (0.82, 0.16, 0.18)
        default: return (0.08, 0.08, 0.10)
        }
    }

    #if canImport(SwiftUI)
    public var color: Color {
        let c = rgbComponents
        return Color(red: c.r, green: c.g, blue: c.b)
    }

    public var barColor: Color {
        let c = barRgbComponents
        return Color(red: c.r, green: c.g, blue: c.b)
    }
    #endif

    public static func < (lhs: BeltRank, rhs: BeltRank) -> Bool {
        lhs.order < rhs.order
    }
}
