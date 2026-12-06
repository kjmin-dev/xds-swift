import XdsUI
import SwiftUI

public struct NavigationSection: View {
    @Environment(\.xdsTheme) private var theme
    @State private var selectedTab = "overview"
    @State private var selectedDest = "home"
    @State private var page = 3

    public init() {}

    public var body: some View {
        PreviewSection("Navigation", description: "Top bar, tab bar, tabs, breadcrumb, pagination, and links.") {
            VStack(alignment: .leading, spacing: theme.space.s3) {
                XdsTopBar(title: "Settings", onBack: {}, surface: .solid) {
                    XdsIconButton(icon: .search, label: "Search", variant: .ghost, size: .sm) {}
                }

                XdsTabs(
                    items: [
                        TabItem(value: "overview", label: "Overview", icon: .house),
                        TabItem(value: "tokens", label: "Tokens", icon: .palette),
                        TabItem(value: "usage", label: "Usage", icon: .fileText),
                    ],
                    value: $selectedTab,
                    label: "Sections",
                    fullWidth: true
                )

                XdsBreadcrumb(items: [
                    BreadcrumbItem(label: "Home", action: {}),
                    BreadcrumbItem(label: "Components", action: {}),
                    BreadcrumbItem(label: "Navigation"),
                ])

                XdsPagination(count: 12, value: $page)

                HStack(spacing: theme.space.s4) {
                    XdsLink("Documentation", href: URL(string: "https://example.com"))
                    XdsLink("External guide", href: URL(string: "https://example.com"), external: true)
                    XdsLink("Disabled", disabled: true)
                }

                XdsTabBar(
                    items: [
                        TabBarItem(value: "home", label: "Home", icon: .house),
                        TabBarItem(value: "explore", label: "Explore", icon: .compass),
                        TabBarItem(value: "alerts", label: "Alerts", icon: .bell, badgeCount: 3),
                        TabBarItem(value: "profile", label: "Profile", icon: .user),
                    ],
                    value: $selectedDest,
                    surface: .solid
                )
            }
        }
    }
}
