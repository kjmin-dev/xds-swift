import XdsUI
import SwiftUI

struct Tier1Section: View {
    @State private var selectedDate: CalendarDate? = previewReferenceDate
    @State private var domain = "xds"
    @Environment(\.xdsTheme) private var theme

    var body: some View {
        PreviewSection("Tier 1 Components") {
            VStack(alignment: .leading, spacing: theme.space.s5) {
                XdsButtonGroup(label: "Alignment", attached: true) {
                    XdsButton("Left", variant: .secondary, size: .sm) {}
                    XdsButton("Center", variant: .secondary, size: .sm) {}
                    XdsButton("Right", variant: .secondary, size: .sm) {}
                }

                XdsSplitButton(
                    label: "Deploy",
                    items: [
                        SplitButtonItem(id: "staging", label: "Deploy to staging"),
                        SplitButtonItem(id: "canary", label: "Canary rollout"),
                        SplitButtonItem(id: "rollback", label: "Rollback", danger: true),
                    ],
                    variant: .primary,
                    size: .md,
                    onPress: {},
                    onSelect: { _ in }
                )

                XdsInputGroup(startAddon: "https://", endAddon: ".xds.dev") {
                    XdsTextField(value: $domain, placeholder: "workspace")
                }

                HStack(spacing: theme.space.s4) {
                    XdsStatusDot(tone: .success, size: .md, pulse: true, label: "Operational")
                    XdsStatusDot(tone: .warning, size: .md, label: "Degraded")
                    XdsStatusDot(tone: .danger, size: .md, label: "Outage")
                }

                XdsMeter(
                    value: 74,
                    label: "Storage used",
                    min: 0,
                    max: 100,
                    low: 30,
                    high: 80,
                    optimum: 20,
                    valueLabel: "74%"
                )

                HStack(spacing: theme.space.s4) {
                    XdsSparkline(
                        data: [12, 18, 15, 24, 21, 30, 34],
                        label: "Weekly signups",
                        variant: .line,
                        tone: .success
                    )
                    XdsSparkline(
                        data: [4, 7, 5, 9, 6, 11, 8],
                        label: "Daily deploys",
                        variant: .bar,
                        tone: .accent
                    )
                }

                XdsStatCard(
                    label: "Active workspaces",
                    value: "12,480",
                    delta: "+14.2%",
                    deltaTone: .success,
                    description: "Compared to previous 30 days",
                    sparkline: [84, 92, 88, 96, 104, 112, 124]
                )

                XdsDescriptionList(
                    items: [
                        DescriptionItem(term: "Region", description: "us-west-2"),
                        DescriptionItem(term: "Runtime", description: "Swift 6.0"),
                        DescriptionItem(term: "Plan", description: "Enterprise"),
                    ],
                    layout: .horizontal
                )

                XdsTimeline(
                    items: [
                        TimelineItem(
                            id: "1",
                            title: "Release tagged",
                            description: "v2.4.0 cut from main branch.",
                            timestamp: "10:15",
                            tone: .accent
                        ),
                        TimelineItem(
                            id: "2",
                            title: "Checks passed",
                            description: "All 11 client suites verified.",
                            timestamp: "10:24",
                            tone: .success
                        ),
                        TimelineItem(
                            id: "3",
                            title: "Canary warning",
                            description: "Elevated p99 latency in eu-west.",
                            timestamp: "10:31",
                            tone: .warning
                        ),
                    ]
                )

                XdsCalendar(
                    label: "Release calendar",
                    value: $selectedDate,
                    today: previewReferenceDate
                )
            }
        }
    }
}
