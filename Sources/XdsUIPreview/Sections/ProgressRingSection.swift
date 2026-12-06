import XdsUI
import SwiftUI

public struct ProgressRingSection: View {
    @Environment(\.xdsTheme) private var theme

    public init() {}

    public var body: some View {
        PreviewSection("ProgressRing", description: "Determinate circular progress indicators across sizes.") {
            VStack(alignment: .leading, spacing: theme.space.s4) {
                HStack(alignment: .center, spacing: theme.space.s5) {
                    XdsProgressRing(value: 0.25, label: "Syncing", size: .sm, showValue: true)
                    XdsProgressRing(value: 0.68, label: "Uploading", size: .md, showValue: true)
                    XdsProgressRing(value: 1.0, label: "Complete", size: .lg, showValue: true)
                }

                HStack(alignment: .center, spacing: theme.space.s5) {
                    XdsProgressRing(value: 0.0, label: "Not started", size: .sm)
                    XdsProgressRing(value: 0.5, label: "Halfway", size: .md)
                    XdsProgressRing(value: 0.85, label: "Nearly done", size: .lg)
                }
            }
        }
    }
}
