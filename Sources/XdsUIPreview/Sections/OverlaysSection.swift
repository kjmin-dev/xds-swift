import XdsUI
import SwiftUI

public struct OverlaysSection: View {
    @Environment(\.xdsTheme) private var theme
    @State private var sheetOpen = false
    @State private var dialogOpen = false
    @State private var popoverOpen = false

    public init() {}

    public var body: some View {
        PreviewSection("Overlays", description: "Bottom sheet, dialog, menu, and popover.") {
            XdsMenu(
                label: "File actions",
                items: [MenuItem(label: "Rename", shortcut: "F2", action: {})],
                triggerMode: .context
            ) { open in
                XdsButton("Hold for actions", variant: .secondary, size: .sm, action: open)
            }
            HStack(spacing: theme.space.s2) {
                XdsButton("Sheet", variant: .secondary, size: .sm) { sheetOpen = true }
                XdsButton("Dialog", variant: .secondary, size: .sm) { dialogOpen = true }
                XdsMenu(
                    label: "Actions",
                    items: [
                        MenuItem(label: "Edit", icon: .pencil) {},
                        MenuItem(label: "Duplicate", icon: .copy) {},
                        MenuItem(label: "Delete", icon: .trash, role: .danger) {},
                    ]
                ) { open in
                    XdsButton("Menu", variant: .secondary, size: .sm, action: open)
                }
                XdsPopover(
                    open: $popoverOpen,
                    title: "Details",
                    trigger: { toggle in
                        XdsButton("Popover", variant: .secondary, size: .sm, action: toggle)
                    }
                ) {
                    XdsText("Contextual popover content presented in a touch sheet.", variant: .body, tone: .secondary)
                }
            }
            .background(
                XdsBottomSheet(open: $sheetOpen, title: "Share workspace") {
                    VStack(spacing: theme.space.s3) {
                        XdsText("Invite teammates to inspect tokens and components.", variant: .body, tone: .secondary)
                        XdsButton("Copy invite link", variant: .primary, fullWidth: true) {
                            sheetOpen = false
                        }
                    }
                    .padding(.horizontal, theme.space.s4)
                }
            )
            .background(
                XdsDialog(
                    open: $dialogOpen,
                    title: "Archive project?",
                    description: "Archived projects stay read-only until restored."
                ) {
                    XdsButton("Cancel", variant: .ghost, size: .sm) { dialogOpen = false }
                    XdsButton("Archive", variant: .danger, size: .sm) { dialogOpen = false }
                }
            )
        }
    }
}
