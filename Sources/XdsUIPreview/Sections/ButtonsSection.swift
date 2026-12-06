import XdsUI
import SwiftUI

public struct ButtonsSection: View {
    @Environment(\.xdsTheme) private var theme
    @State private var toggled = true
    private let extraVariants: [CustomButtonVariant]

    public init(extraVariants: [CustomButtonVariant] = []) {
        self.extraVariants = extraVariants
    }

    public var body: some View {
        PreviewSection("Buttons", description: "Variants, sizes, states, and icon buttons.") {
            VStack(alignment: .leading, spacing: theme.space.s3) {
                HStack(spacing: theme.space.s2) {
                    XdsButton("Primary", variant: .primary) {}
                    XdsButton("Secondary", variant: .secondary) {}
                }
                HStack(spacing: theme.space.s2) {
                    XdsButton("Ghost", variant: .ghost) {}
                    XdsButton("Danger", variant: .danger) {}
                }
                HStack(spacing: theme.space.s2) {
                    XdsButton("Small", variant: .primary, size: .sm) {}
                    XdsButton("Medium", variant: .primary, size: .md) {}
                    XdsButton("Large", variant: .primary, size: .lg) {}
                }
                HStack(spacing: theme.space.s2) {
                    XdsButton("Leading", variant: .secondary, iconStart: .plus) {}
                    XdsButton("Selected", variant: .secondary, selected: toggled) {
                        toggled.toggle()
                    }
                }
                HStack(spacing: theme.space.s2) {
                    XdsButton("Loading", variant: .primary, loading: true) {}
                    XdsButton("Disabled", variant: .secondary, disabled: true) {}
                }
                XdsButton("Full width", variant: .primary, fullWidth: true) {}
                HStack(spacing: theme.space.s2) {
                    XdsIconButton(icon: .heart, label: "Like", variant: .primary, size: .md) {}
                    XdsIconButton(icon: .bookmark, label: "Save", variant: .secondary, selected: true) {}
                    XdsIconButton(icon: .settings, label: "Settings", variant: .ghost) {}
                    XdsIconButton(icon: .trash, label: "Delete", variant: .danger) {}
                }
                ForEach(extraVariants, id: \.name) { variant in
                    VStack(alignment: .leading, spacing: theme.space.s2) {
                        HStack(spacing: theme.space.s2) {
                            XdsButton(variant.name, variant: variant, size: .sm) {}
                            XdsButton(variant.name, variant: variant, size: .md) {}
                            XdsButton("Off", variant: variant, disabled: true) {}
                        }
                        HStack(spacing: theme.space.s2) {
                            XdsButton("Saving", variant: variant, loading: true) {}
                            XdsIconButton(icon: .star, label: variant.name, variant: variant) {}
                        }
                    }
                }
            }
        }
    }
}
