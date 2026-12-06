import SwiftUI

public enum BannerTone: String, Sendable, Hashable, CaseIterable {
    case info
    case success
    case warning
    case danger
}

public struct BannerAction {
    public let label: String
    public let onPress: () -> Void

    public init(label: String, onPress: @escaping () -> Void) {
        self.label = label
        self.onPress = onPress
    }
}

/// Inline status banner with tone icon, optional title, message, action button, and dismiss button.
public struct XdsBanner: View {
    private let message: String
    private let title: String?
    private let tone: BannerTone?
    private let action: BannerAction?
    private let onDismiss: (() -> Void)?
    private let dismissLabel: String?

    @Environment(\.xdsTheme) private var theme
    @Environment(\.xdsDefaults) private var defaults
    @Environment(\.xdsLabels) private var labels

    public init(
        _ message: String,
        title: String? = nil,
        tone: BannerTone? = nil,
        action: BannerAction? = nil,
        onDismiss: (() -> Void)? = nil,
        dismissLabel: String? = nil
    ) {
        self.message = message
        self.title = title
        self.tone = tone
        self.action = action
        self.onDismiss = onDismiss
        self.dismissLabel = dismissLabel
    }

    private var resolvedTone: BannerTone {
        tone ?? defaults.banner.tone ?? .info
    }

    private var toneLook: (background: Color, accent: Color, icon: IconName) {
        let c = theme.colors
        switch resolvedTone {
        case .info: return (c.bannerInfoBackground, c.bannerInfoAccent, .info)
        case .success: return (c.bannerSuccessBackground, c.bannerSuccessAccent, .circleCheck)
        case .warning: return (c.bannerWarningBackground, c.bannerWarningAccent, .triangleAlert)
        case .danger: return (c.bannerDangerBackground, c.bannerDangerAccent, .circleAlert)
        }
    }

    public var body: some View {
        let c = theme.colors
        let look = toneLook
        let shape = RoundedRectangle(cornerRadius: theme.radius.md, style: .continuous)

        HStack(alignment: .top, spacing: theme.space.s3) {
            XdsIcon(look.icon, size: .md, color: look.accent)
                .padding(.top, theme.space.s0_5)

            VStack(alignment: .leading, spacing: theme.space.s1) {
                if let title {
                    XdsText(title, variant: .bodyStrong, tone: .inherit, color: c.bannerText)
                }
                XdsText(message, variant: .detail, tone: .inherit, color: c.bannerText)
                if let action {
                    XdsButton(action.label, variant: .secondary, size: .sm, action: action.onPress)
                        .padding(.top, theme.space.s1)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            if let onDismiss {
                XdsIconButton(
                    icon: .x,
                    label: dismissLabel ?? labels.dismiss,
                    variant: .ghost,
                    size: .sm,
                    action: onDismiss
                )
            }
        }
        .padding(theme.space.s3)
        .background(shape.fill(look.background))
        .overlay(shape.strokeBorder(look.accent.opacity(0.3), lineWidth: theme.border.widthThin))
        .accessibilityElement(children: .contain)
    }
}
