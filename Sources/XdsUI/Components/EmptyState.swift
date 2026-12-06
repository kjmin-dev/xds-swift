import SwiftUI

/// Centered placeholder shown when a view or collection has no content yet.
public struct XdsEmptyState<Action: View>: View {
    private let icon: IconName?
    private let title: String
    private let description: String?
    private let action: Action?

    @Environment(\.xdsTheme) private var theme

    public init(
        icon: IconName? = nil,
        title: String,
        description: String? = nil,
        @ViewBuilder action: () -> Action
    ) {
        self.icon = icon
        self.title = title
        self.description = description
        self.action = action()
    }

    public var body: some View {
        VStack(spacing: theme.space.s3) {
            if let icon {
                XdsIcon(icon, size: .xl, color: theme.colors.emptyStateIcon)
            }
            VStack(spacing: theme.space.s1_5) {
                XdsText(title, variant: .heading, tone: .primary, alignment: .center)
                if let description {
                    XdsText(description, variant: .detail, tone: .secondary, alignment: .center)
                }
            }
            if let action {
                action.padding(.top, theme.space.s1)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, theme.space.s8)
        .padding(.horizontal, theme.space.s6)
    }
}

public extension XdsEmptyState where Action == EmptyView {
    init(icon: IconName? = nil, title: String, description: String? = nil) {
        self.icon = icon
        self.title = title
        self.description = description
        self.action = nil
    }
}
