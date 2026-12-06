import XdsUI
import SwiftUI

public struct IconsSection: View {
    @Environment(\.xdsTheme) private var theme

    public init() {}

    public var body: some View {
        let sample: [IconName] = [
            .house, .search, .bell, .settings, .heart, .star,
            .calendar, .clock, .check, .plus, .pencil, .trash,
            .palette, .sparkles, .repeat, .shuffle, .shield, .globe,
        ]

        PreviewSection("Icons", description: "Vector icons rendered from design/icons.") {
            LazyVGrid(
                columns: Array(repeating: GridItem(.flexible()), count: 6),
                spacing: theme.space.s3
            ) {
                ForEach(sample, id: \.self) { icon in
                    VStack(spacing: theme.space.s1) {
                        XdsIcon(icon, size: .md, color: theme.colors.textPrimary)
                        XdsText(icon.rawValue, variant: .footnote, tone: .secondary, lineLimit: 1)
                    }
                }
            }
        }
    }
}
