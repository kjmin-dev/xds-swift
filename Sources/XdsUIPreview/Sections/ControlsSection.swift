import XdsUI
import SwiftUI

public struct ControlsSection: View {
    @Environment(\.xdsTheme) private var theme
    @State private var checked = true
    @State private var unchecked = false
    @State private var mixed = false
    @State private var switchOn = true
    @State private var switchOff = false
    @State private var radio = "standard"
    @State private var segment = "day"
    @State private var sliderValue: Double = 60
    @State private var priceRange: ClosedRange<Double> = 20...75
    @State private var activeChip = "all"

    public init() {}

    public var body: some View {
        PreviewSection("Controls", description: "Selection controls, chips, segments, and slider.") {
            VStack(alignment: .leading, spacing: theme.space.s3) {
                XdsCheckbox("Receive updates", checked: $checked)
                XdsCheckbox("Optional digest", checked: $unchecked)
                XdsCheckbox("Select all items", checked: $mixed, indeterminate: true)
                XdsCheckbox("Disabled option", checked: .constant(true), disabled: true)

                XdsDivider()

                XdsSwitch("Notifications", checked: $switchOn)
                XdsSwitch("Offline mode", checked: $switchOff)
                XdsSwitch("Locked setting", checked: .constant(true), disabled: true)

                XdsDivider()

                XdsRadioGroup(
                    label: "Delivery speed",
                    options: [
                        RadioOption(value: "standard", label: "Standard", description: "3–5 business days"),
                        RadioOption(value: "express", label: "Express", description: "Next business day"),
                        RadioOption(value: "disabled", label: "Unavailable", disabled: true),
                    ],
                    value: $radio
                )

                XdsDivider()

                XdsSegmentedControl(
                    options: [
                        SegmentedOption(value: "day", label: "Day"),
                        SegmentedOption(value: "week", label: "Week"),
                        SegmentedOption(value: "month", label: "Month"),
                    ],
                    value: $segment,
                    fullWidth: true
                )

                XdsChipBar(label: "Categories") {
                    XdsChip("All", iconStart: .sparkles, selected: activeChip == "all") {
                        activeChip = "all"
                    }
                    XdsChip("Design", selected: activeChip == "design") {
                        activeChip = "design"
                    }
                    XdsChip("iOS", selected: activeChip == "ios") {
                        activeChip = "ios"
                    }
                    XdsChip("Disabled", disabled: true) {}
                }

                XdsSlider(label: "Volume", value: $sliderValue, min: 0, max: 100, step: 5, showValue: true)
                XdsSlider(label: "Price range", values: $priceRange, min: 0, max: 100, step: 5, showValue: true)
            }
        }
    }
}
