import XdsUI
import SwiftUI

struct ExtendedComponentsSection: View {
    @State private var alertOpen = false
    @State private var scheduleAt = "2026-03-10T09:30"
    @State private var slug = "xds-design"
    @State private var digest = true
    @State private var tags = ["design-systems", "swiftui"]
    @Environment(\.xdsTheme) private var theme

    var body: some View {
        PreviewSection("Extended Components") {
            VStack(alignment: .leading, spacing: theme.space.s4) {
                XdsButton("Delete workspace", variant: .danger) {
                    alertOpen = true
                }
                XdsAlertDialog(
                    open: alertOpen,
                    title: "Delete workspace?",
                    description: "This removes all projects and cannot be undone.",
                    tone: .danger,
                    confirmLabel: "Delete",
                    onConfirm: { alertOpen = false },
                    onCancel: { alertOpen = false },
                    onOpenChange: { alertOpen = $0 }
                )
                XdsCollapsible(title: "Release notes", defaultOpen: true) {
                    XdsText("Includes density tokens, reduced motion, and new components.")
                }
                XdsCopyButton(value: "xds doctor", label: "Copy command")
                XdsCodeBlock(
                    code: "xds doctor\nmise run check:swift",
                    language: "sh",
                    title: "Install",
                    showLineNumbers: true
                )
                XdsDateTimePicker(
                    label: "Publish window",
                    value: scheduleAt,
                    description: "Scheduled in your local time zone.",
                    onValueChange: { scheduleAt = $0 }
                )
                XdsFormField(
                    label: "Workspace slug",
                    description: "Lowercase letters and hyphens only.",
                    required: true
                ) {
                    XdsTextField(label: "Slug", value: $slug)
                }
                XdsFieldset(
                    legend: "Notification defaults",
                    description: "Choose how release updates reach your team."
                ) {
                    XdsCheckbox("Email digest", checked: $digest)
                }
                XdsTagInput(
                    label: "Reviewers",
                    values: tags,
                    placeholder: "Add a tag...",
                    onValuesChange: { tags = $0 }
                )
            }
        }
    }
}
