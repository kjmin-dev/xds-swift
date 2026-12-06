import XdsUI
import SwiftUI

public struct FeedbackSection: View {
    @Environment(\.xdsTheme) private var theme
    @State private var toastOpen = false
    @State private var queue: [ToastEntry] = []

    public init() {}

    public var body: some View {
        PreviewSection("Feedback & Indicators", description: "Badges, banners, progress, skeletons, and toasts.") {
            VStack(alignment: .leading, spacing: theme.space.s3) {
                HStack(spacing: theme.space.s2) {
                    XdsBadge("Neutral", tone: .neutral)
                    XdsBadge("Accent", tone: .accent, dot: true)
                    XdsBadge("Success", tone: .success, icon: .check)
                    XdsBadge("Warning", tone: .warning)
                    XdsBadge("Danger", tone: .danger)
                }

                HStack(spacing: theme.space.s4) {
                    XdsCountBadge(count: 4)
                    XdsCountBadge(count: 120, max: 99)
                    XdsCountBadge(count: 7) {
                        XdsIcon(.bell, size: .md)
                    }
                    XdsSpinner(size: .sm)
                    XdsSpinner(size: .md)
                    XdsSpinner(size: .lg)
                }

                XdsProgressBar(value: 68, label: "Upload progress")

                VStack(spacing: theme.space.s2) {
                    XdsBanner("Sync is running in the background.", title: "Info", tone: .info)
                    XdsBanner("All design tokens passed contrast checks.", tone: .success, onDismiss: {})
                    XdsBanner("Two overrides use deprecated tokens.", tone: .warning, action: BannerAction(label: "Review", onPress: {}))
                    XdsBanner("Unable to save changes.", tone: .danger, onDismiss: {})
                }

                HStack(spacing: theme.space.s3) {
                    XdsSkeleton(shape: .circle, width: 40, height: 40)
                    VStack(alignment: .leading, spacing: theme.space.s1_5) {
                        XdsSkeleton(shape: .text, width: 140)
                        XdsSkeleton(shape: .text, width: 200)
                    }
                }
                XdsSkeleton(shape: .rect, height: 56)

                XdsEmptyState(
                    icon: .inboxIconFallback,
                    title: "No notifications yet",
                    description: "Updates from your team will appear here."
                ) {
                    XdsButton("Refresh", variant: .secondary, size: .sm) {}
                }

                XdsToastBanner(message: "Saved to design system.", actionLabel: "Undo") {}

                HStack(spacing: theme.space.s2) {
                    XdsButton("Show Toast", variant: .secondary, size: .sm) {
                        toastOpen = true
                    }
                    XdsButton("Enqueue Toast", variant: .secondary, size: .sm) {
                        queue.append(ToastEntry(message: "Queued item #\(queue.count + 1)"))
                    }
                }
                XdsToast(open: $toastOpen, message: "Toast triggered from preview.")
                XdsToastQueue(toasts: queue) { id in
                    queue.removeAll { $0.id == id }
                }
            }
        }
    }
}

private extension IconName {
    static var inboxIconFallback: IconName { .bell }
}
