import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

/// Badge visuel fidèle à une ceinture IBJJF avec son manchon noir ou rouge.
public struct BeltRankBadge: View {
    public let belt: BeltRank
    public var compact: Bool = false

    public init(belt: BeltRank, compact: Bool = false) {
        self.belt = belt
        self.compact = compact
    }

    public var body: some View {
        HStack(spacing: 7) {
            ZStack(alignment: .trailing) {
                RoundedRectangle(cornerRadius: 3, style: .continuous)
                    .fill(belt.color)
                    .overlay(
                        RoundedRectangle(cornerRadius: 3, style: .continuous)
                            .strokeBorder(Color.white.opacity(belt == .black ? 0.35 : 0.2), lineWidth: 0.5)
                    )
                    .frame(width: compact ? 22 : 28, height: compact ? 9 : 11)

                Rectangle()
                    .fill(belt.barColor)
                    .frame(width: compact ? 6 : 8, height: compact ? 9 : 11)
                    .padding(.trailing, 3)
            }

            Text(compact ? belt.shortName : belt.displayName)
                .font(TatamiTheme.microLabel)
                .foregroundStyle(.white.opacity(0.92))
        }
        .padding(.horizontal, compact ? 9 : 12)
        .padding(.vertical, compact ? 5 : 6)
        .background(
            Capsule()
                .fill(Color.white.opacity(0.08))
                .overlay(Capsule().strokeBorder(Color.white.opacity(0.14), lineWidth: 0.6))
        )
    }
}

/// Indicateur de difficulté progressif de 1 à 10 barres haute précision.
public struct DifficultyMeter: View {
    public let level: Int // 1...10

    public init(level: Int) {
        self.level = max(1, min(10, level))
    }

    public var body: some View {
        HStack(spacing: 2.5) {
            ForEach(1...10, id: \.self) { index in
                RoundedRectangle(cornerRadius: 1.5, style: .continuous)
                    .fill(index <= level ? barColor(for: level) : Color.white.opacity(0.12))
                    .frame(width: 4, height: index <= level ? 10 : 7)
            }
            Text("\(level)/10")
                .font(TatamiTheme.captionMono)
                .foregroundStyle(.white.opacity(0.72))
                .padding(.leading, 4)
        }
    }

    private func barColor(for difficulty: Int) -> Color {
        switch difficulty {
        case 1...3: return Color(red: 0.32, green: 0.84, blue: 0.62)
        case 4...6: return TatamiTheme.accentPrimary
        case 7...8: return TatamiTheme.biomechForce
        default: return TatamiTheme.dangerTarget
        }
    }
}

/// Bouton pilule spatial tactile avec retour haptique doux et état actif lumineux.
public struct SpatialPillButton: View {
    public let title: String
    public let systemImage: String
    public let isSelected: Bool
    public let action: () -> Void

    public init(
        title: String,
        systemImage: String,
        isSelected: Bool = false,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.systemImage = systemImage
        self.isSelected = isSelected
        self.action = action
    }

    public var body: some View {
        Button {
            #if os(iOS)
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
            #endif
            action()
        } label: {
            HStack(spacing: 6) {
                Image(systemName: systemImage)
                    .font(.system(size: 13, weight: .semibold))
                Text(title)
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
            }
            .foregroundStyle(isSelected ? Color.black : Color.white.opacity(0.88))
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(isSelected ? TatamiTheme.accentSecondary : Color.white.opacity(0.08))
                    .overlay(
                        Capsule()
                            .strokeBorder(
                                isSelected ? Color.white : Color.white.opacity(0.15),
                                lineWidth: 0.75
                            )
                    )
            )
        }
        .buttonStyle(.plain)
        .animation(TatamiTheme.springSnappy, value: isSelected)
    }
}

/// Anneau de maîtrise style Apple Fitness+ pour la progression par ceinture.
public struct MasteryRingView: View {
    public let progress: Double
    public let accentColor: Color
    public var size: CGFloat = 58
    public var lineWidth: CGFloat = 6

    public init(progress: Double, accentColor: Color, size: CGFloat = 58, lineWidth: CGFloat = 6) {
        self.progress = max(0, min(1, progress))
        self.accentColor = accentColor
        self.size = size
        self.lineWidth = lineWidth
    }

    public var body: some View {
        ZStack {
            Circle()
                .stroke(Color.white.opacity(0.10), lineWidth: lineWidth)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    AngularGradient(
                        colors: [accentColor.opacity(0.75), accentColor],
                        center: .center
                    ),
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(TatamiTheme.springSmooth, value: progress)

            Text("\(Int(round(progress * 100)))%")
                .font(.system(size: size * 0.24, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
        }
        .frame(width: size, height: size)
    }
}
