import XdsUI
import SwiftUI

public struct TypographySection: View {
    @Environment(\.xdsTheme) private var theme

    public init() {}

    public var body: some View {
        PreviewSection("Typography", description: "Type roles and tones.") {
            VStack(alignment: .leading, spacing: theme.space.s2) {
                ForEach(TextVariant.allCases, id: \.self) { variant in
                    XdsText("Role: \(variant.rawValue)", variant: variant, tone: .primary)
                }
                XdsDivider()
                HStack(spacing: theme.space.s3) {
                    XdsText("Primary", variant: .label, tone: .primary)
                    XdsText("Secondary", variant: .label, tone: .secondary)
                    XdsText("Accent", variant: .label, tone: .accent)
                    XdsText("Success", variant: .label, tone: .success)
                    XdsText("Danger", variant: .label, tone: .danger)
                }
            }
        }
    }
}
