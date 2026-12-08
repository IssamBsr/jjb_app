import SwiftUI

/// Système de design futuriste Apple Spatial / Liquid Glass pour TATAMI.
/// Inspiré des standards Apple Human Interface Guidelines (iOS 18 / visionOS) :
/// surfaces en verre dépoli, micro-bordures spéculaires, typographie SF Pro haute lisibilité,
/// contraste élevé sur studio sombre obsidienne sans surcharge visuelle.
public enum TatamiTheme {
    // MARK: - Palette Studio & Surfaces
    public static let studioBackground = Color(red: 0.035, green: 0.042, blue: 0.056)
    public static let studioElevated = Color(red: 0.068, green: 0.078, blue: 0.102)
    public static let glassTint = Color.white.opacity(0.065)
    public static let glassBorder = Color.white.opacity(0.14)
    public static let glassHighlight = Color.white.opacity(0.28)

    // MARK: - Accents Apple Titanium & Biomécanique
    public static let accentPrimary = Color(red: 0.24, green: 0.68, blue: 1.0)      // Ice Cyan Apple Spatial
    public static let accentSecondary = Color(red: 0.94, green: 0.96, blue: 0.99)   // Titanium Silver
    public static let biomechGrip = Color(red: 0.18, green: 0.86, blue: 0.82)       // Grip Spatial Teal
    public static let biomechForce = Color(red: 1.0, green: 0.58, blue: 0.20)       // Force Vector Amber
    public static let dangerTarget = Color(red: 1.0, green: 0.32, blue: 0.36)       // Joint / Submission Coral

    // MARK: - Typographie SF Pro
    public static let heroTitle = Font.system(size: 30, weight: .bold, design: .rounded)
    public static let sectionTitle = Font.system(size: 20, weight: .semibold, design: .rounded)
    public static let cardTitle = Font.system(size: 16, weight: .semibold, design: .default)
    public static let bodyText = Font.system(size: 14, weight: .regular, design: .default)
    public static let captionMono = Font.system(size: 12, weight: .medium, design: .monospaced)
    public static let microLabel = Font.system(size: 11, weight: .semibold, design: .rounded)

    // MARK: - Animations Apple Spring
    public static let springSmooth = Animation.spring(response: 0.38, dampingFraction: 0.84)
    public static let springSnappy = Animation.spring(response: 0.26, dampingFraction: 0.78)
    public static let springCamera = Animation.spring(response: 0.55, dampingFraction: 0.88)

    // MARK: - Rayons de courbure
    public static let radiusLarge: CGFloat = 24
    public static let radiusMedium: CGFloat = 16
    public static let radiusPill: CGFloat = 999
}

public extension View {
    /// Applique un effet de verre dépoli Apple Liquid Glass avec liseré spéculaire supérieur.
    func tatamiLiquidGlass(cornerRadius: CGFloat = TatamiTheme.radiusLarge, prominence: Double = 1.0) -> some View {
        self
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color.white.opacity(0.11 * prominence),
                                        Color.white.opacity(0.02 * prominence)
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .strokeBorder(
                                LinearGradient(
                                    colors: [
                                        TatamiTheme.glassHighlight.opacity(prominence),
                                        TatamiTheme.glassBorder.opacity(0.6 * prominence),
                                        Color.white.opacity(0.04)
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 0.75
                            )
                    )
            )
            .shadow(color: .black.opacity(0.32), radius: 18, x: 0, y: 10)
    }
}
