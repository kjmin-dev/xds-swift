import XdsUI
import SwiftUI

public struct FieldsSection: View {
    @Environment(\.xdsTheme) private var theme
    @State private var name = "Kyoungjun"
    @State private var password = "correct-horse-battery"
    @State private var invalid = "bad@"
    @State private var notes = "Multiline note with token chrome."
    @State private var search = "SwiftUI"
    @State private var selectedCountry: String? = "kr"
    @State private var selectedTags: Set<String> = ["ios", "swift"]
    @State private var comboValue: String? = "seoul"
    @State private var comboValues: [String] = ["seoul", "tokyo"]
    @State private var pickedDate: CalendarDate? = previewReferenceDate
    @State private var pickedRange: CalendarDateRange? = CalendarDateRange(
        start: previewReferenceDate,
        end: CalendarDate(year: 2026, month: 12, day: 19)
    )
    @State private var pickedTime: TimeOfDay? = TimeOfDay(hour: 10, minute: 30)

    public init() {}

    public var body: some View {
        PreviewSection("Fields & Pickers", description: "Text inputs and touch sheet pickers.") {
            VStack(alignment: .leading, spacing: theme.space.s3) {
                XdsTextField(
                    label: "Display name",
                    value: $name,
                    placeholder: "Enter name",
                    description: "Shown on your profile.",
                    maxLength: 32
                )
                XdsTextField(
                    label: "Password",
                    value: $password,
                    placeholder: "Enter password",
                    secure: true
                )
                XdsTextField(
                    label: "Email",
                    value: $invalid,
                    placeholder: "you@example.com",
                    error: "Enter a valid email address."
                )
                XdsTextField(
                    label: "Read only",
                    value: .constant("xds-1.3.0"),
                    readOnly: true
                )
                XdsTextField(
                    label: "Notes",
                    value: $notes,
                    placeholder: "Add notes",
                    multiline: true,
                    rows: 3
                )
                XdsSearchField(label: "Search", value: $search, placeholder: "Search components")

                XdsSelect(
                    label: "Country",
                    options: [
                        SelectOption(value: "kr", label: "South Korea"),
                        SelectOption(value: "jp", label: "Japan"),
                        SelectOption(value: "us", label: "United States"),
                    ],
                    value: $selectedCountry
                )
                XdsSelect(
                    label: "Platforms",
                    options: [
                        SelectOption(value: "ios", label: "iOS"),
                        SelectOption(value: "swift", label: "SwiftUI"),
                        SelectOption(value: "uikit", label: "UIKit"),
                    ],
                    values: $selectedTags
                )
                XdsCombobox(
                    label: "City",
                    options: [
                        SelectOption(value: "seoul", label: "Seoul"),
                        SelectOption(value: "busan", label: "Busan"),
                        SelectOption(value: "tokyo", label: "Tokyo"),
                        SelectOption(value: "sanfrancisco", label: "San Francisco"),
                    ],
                    value: $comboValue
                )
                XdsCombobox(
                    label: "Cities",
                    options: [
                        SelectOption(value: "seoul", label: "Seoul"),
                        SelectOption(value: "busan", label: "Busan"),
                        SelectOption(value: "tokyo", label: "Tokyo"),
                        SelectOption(value: "sanfrancisco", label: "San Francisco"),
                    ],
                    values: $comboValues
                )
                XdsDatePicker(label: "Release date", value: $pickedDate, today: previewReferenceDate)
                XdsDateRangePicker(label: "Sprint window", value: $pickedRange, today: previewReferenceDate)
                XdsTimePicker(label: "Standup time", value: $pickedTime)
            }
        }
    }
}
