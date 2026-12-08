import SwiftUI

/// Sélecteur segmenté Apple Liquid Glass pour basculer entre Tous, Gi (Kimono) et No-Gi.
public struct DisciplinePicker: View {
    @Binding public var selection: DisciplineFilter
    @Namespace private var pillNamespace

    public init(selection: Binding<DisciplineFilter>) {
        self._selection = selection
    }

    public var body: some View {
        HStack(spacing: 4) {
            ForEach(DisciplineFilter.allCases) { filter in
                let isSelected = selection == filter
                Button {
                    withAnimation(TatamiTheme.springSnappy) {
                        selection = filter
                    }
                } label: {
                    Text(filter.rawValue)
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .foregroundStyle(isSelected ? Color.black : Color.white.opacity(0.75))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background {
                            if isSelected {
                                Capsule()
                                    .fill(TatamiTheme.accentSecondary)
                                    .matchedGeometryEffect(id: "discipline-pill", in: pillNamespace)
                            }
                        }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(4)
        .background(
            Capsule()
                .fill(Color.white.opacity(0.07))
                .overlay(Capsule().strokeBorder(TatamiTheme.glassBorder, lineWidth: 0.7))
        )
    }
}
