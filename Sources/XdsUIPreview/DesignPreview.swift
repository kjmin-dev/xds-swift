import XdsUI
import SwiftUI

public enum DesignPreviewSection: String, Sendable, Hashable, CaseIterable, Identifiable {
    // keep-sorted start
    case buttons
    case carousel
    case checkboxGroup = "checkbox-group"
    case colorPicker = "color-picker"
    case colors
    case containers
    case controls
    case extended
    case feedback
    case fields
    case fileUpload = "file-upload"
    case icons
    case navigation
    case navigationRail = "navigation-rail"
    case numberField = "number-field"
    case overlays
    case pinInput = "pin-input"
    case progressRing = "progress-ring"
    case rating
    case sizes
    case steps = "steps"
    case tier1
    case toggleGroup = "toggle-group"
    case typography
    // keep-sorted end

    public var id: String { rawValue }
}

public enum DesignPreviewOverlay: String, Sendable, Hashable, CaseIterable, Identifiable {
    // keep-sorted start
    case combobox
    case datepicker
    case daterange
    case dialog
    case menu
    case popover
    case select
    case sheet
    case timepicker
    case toast
    // keep-sorted end

    public var id: String { rawValue }
}

/// Complete design system preview showcasing every token, component, and open overlay state.
public struct DesignPreview: View {
    private let section: DesignPreviewSection?
    private let openOverlay: DesignPreviewOverlay?
    private let scrolls: Bool
    private let onBack: (() -> Void)?
    private let onToggleTheme: (() -> Void)?
    private let extraButtonVariants: [CustomButtonVariant]
    private let locale: String?
    private let layoutDirection: LayoutDirection?

    @Environment(\.xdsTheme) private var theme
    @State private var previewMonth = CalendarDate(
        year: previewReferenceDate.year,
        month: previewReferenceDate.month,
        day: 1
    )
    @State private var comboQuery = ""

    public init(
        section: DesignPreviewSection? = nil,
        openOverlay: DesignPreviewOverlay? = nil,
        scrolls: Bool = true,
        onBack: (() -> Void)? = nil,
        onToggleTheme: (() -> Void)? = nil,
        extraButtonVariants: [CustomButtonVariant] = [],
        locale: String? = nil,
        layoutDirection: LayoutDirection? = nil
    ) {
        self.section = section
        self.openOverlay = openOverlay
        self.scrolls = scrolls
        self.onBack = onBack
        self.onToggleTheme = onToggleTheme
        self.extraButtonVariants = extraButtonVariants
        self.locale = locale
        self.layoutDirection = layoutDirection
    }

    public var body: some View {
        let content = previewContent
        if let locale, let layoutDirection {
            content
                .xdsLabels(locale: locale, applyDirection: false)
                .environment(\.layoutDirection, layoutDirection)
        } else if let locale {
            content.xdsLabels(locale: locale, applyDirection: true)
        } else if let layoutDirection {
            content.environment(\.layoutDirection, layoutDirection)
        } else {
            content
        }
    }

    @ViewBuilder
    private var previewContent: some View {
        let c = theme.colors

        ZStack {
            c.backgroundBase.ignoresSafeArea()

            VStack(spacing: 0) {
                XdsTopBar(title: "Design Preview", onBack: onBack, surface: .solid) {
                    if let onToggleTheme {
                        XdsIconButton(
                            icon: .sunMoon,
                            label: "Toggle theme",
                            variant: .ghost,
                            size: .sm,
                            action: onToggleTheme
                        )
                    }
                }

                if scrolls {
                    ScrollView(.vertical) {
                        sectionsBody
                    }
                } else {
                    sectionsBody
                }
            }

            if let openOverlay {
                overlaySpecimen(openOverlay)
            }
        }
    }

    private var sectionsBody: some View {
        VStack(alignment: .leading, spacing: theme.space.s6) {
            if let section {
                sectionView(section)
            } else {
                ColorsSection()
                TypographySection()
                SizesSection()
                ButtonsSection(extraVariants: extraButtonVariants)
                ToggleGroupSection()
                ControlsSection()
                CheckboxGroupSection()
                NumberFieldSection()
                PinInputSection()
                StepsSection()

                FieldsSection()
                FileUploadSection()
                FeedbackSection()
                RatingSection()
                ColorPickerSection()
                CarouselSection()
                ProgressRingSection()
                ContainersSection()
                NavigationSection()
                NavigationRailSection()
                OverlaysSection()
                ExtendedComponentsSection()
                Tier1Section()
                IconsSection()
            }
        }
        .padding(theme.space.s4)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    @ViewBuilder
    private func sectionView(_ section: DesignPreviewSection) -> some View {
        switch section {
        case .colors: ColorsSection()
        case .typography: TypographySection()
        case .sizes: SizesSection()
        case .buttons: ButtonsSection(extraVariants: extraButtonVariants)
        case .toggleGroup: ToggleGroupSection()
        case .controls: ControlsSection()
        case .checkboxGroup: CheckboxGroupSection()
        case .numberField: NumberFieldSection()
        case .pinInput: PinInputSection()
        case .steps: StepsSection()

        case .fields: FieldsSection()
        case .fileUpload: FileUploadSection()
        case .feedback: FeedbackSection()
        case .rating: RatingSection()
        case .colorPicker: ColorPickerSection()
        case .carousel: CarouselSection()
        case .progressRing: ProgressRingSection()
        case .containers: ContainersSection()
        case .navigation: NavigationSection()
        case .navigationRail: NavigationRailSection()
        case .overlays: OverlaysSection()
        case .extended: ExtendedComponentsSection()
        case .tier1: Tier1Section()
        case .icons: IconsSection()
        }
    }

    @ViewBuilder
    private func overlaySpecimen(_ overlay: DesignPreviewOverlay) -> some View {
        switch overlay {
        case .sheet:
            XdsBottomSheetOverlay(title: "Share workspace", surface: .solid, onDismiss: {}) {
                VStack(alignment: .leading, spacing: theme.space.s3) {
                    XdsText("Invite teammates to inspect tokens and components.", variant: .body, tone: .secondary)
                    XdsButton("Copy invite link", variant: .primary, fullWidth: true) {}
                }
                .padding(.horizontal, theme.space.s4)
            }
        case .dialog:
            XdsDialogOverlay(
                title: "Archive project?",
                description: "Archived projects stay read-only until restored.",
                onClose: {},
                content: { EmptyView() },
                actions: {
                    XdsButton("Cancel", variant: .ghost, size: .sm) {}
                    XdsButton("Archive", variant: .danger, size: .sm) {}
                }
            )
        case .menu:
            XdsBottomSheetOverlay(title: "Actions", onDismiss: {}) {
                XdsMenuList(
                    items: [
                        MenuItem(label: "Edit", icon: .pencil) {},
                        MenuItem(label: "Duplicate", icon: .copy) {},
                        MenuItem(label: "Delete", icon: .trash, role: .danger) {},
                    ],
                    onSelect: {}
                )
            }
        case .popover:
            XdsBottomSheetOverlay(title: "Details", onDismiss: {}) {
                XdsText(
                    "Contextual popover content presented in a touch sheet.",
                    variant: .body,
                    tone: .secondary
                )
                .padding(.horizontal, theme.space.s4)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        case .select:
            XdsBottomSheetOverlay(title: "Country", onDismiss: {}) {
                VStack(spacing: 0) {
                    XdsListRow(title: "South Korea", selected: true, onPress: {}) {
                        XdsIcon(.check, size: .sm, color: theme.colors.accentDefault)
                    }
                    XdsListRow(title: "Japan", onPress: {})
                    XdsListRow(title: "United States", onPress: {})
                }
            }
        case .combobox:
            XdsBottomSheetOverlay(title: "City", onDismiss: {}) {
                VStack(spacing: theme.space.s3) {
                    XdsSearchField(value: $comboQuery, placeholder: "Search cities")
                        .padding(.horizontal, theme.space.s4)
                    VStack(spacing: 0) {
                        XdsListRow(title: "Seoul", selected: true, onPress: {}) {
                            XdsIcon(.check, size: .sm, color: theme.colors.accentDefault)
                        }
                        XdsListRow(title: "Busan", onPress: {})
                        XdsListRow(title: "Tokyo", onPress: {})
                    }
                }
            }
        case .datepicker:
            XdsBottomSheetOverlay(title: "Release date", onDismiss: {}) {
                XdsDatePickerCalendarContent(
                    displayedMonth: $previewMonth,
                    selected: previewReferenceDate,
                    today: previewReferenceDate,
                    onSelect: { _ in }
                )
            }
        case .daterange:
            XdsBottomSheetOverlay(title: "Sprint window", onDismiss: {}) {
                XdsDateRangeCalendarContent(
                    months: [
                        CalendarDate(year: previewReferenceDate.year, month: previewReferenceDate.month, day: 1),
                        CalendarDate(year: previewReferenceDate.year, month: previewReferenceDate.month, day: 1).addingMonths(1),
                    ],
                    start: previewReferenceDate,
                    end: CalendarDate(year: 2026, month: 12, day: 19),
                    today: previewReferenceDate,
                    onSelectDay: { _ in },
                    onDone: {}
                )
            }
        case .timepicker:
            XdsBottomSheetOverlay(title: "Standup time", onDismiss: {}) {
                VStack(spacing: 0) {
                    XdsListRow(title: "9:30 AM", onPress: {})
                    XdsListRow(title: "10:00 AM", onPress: {})
                    XdsListRow(title: "10:30 AM", selected: true, onPress: {}) {
                        XdsIcon(.check, size: .sm, color: theme.colors.accentDefault)
                    }
                    XdsListRow(title: "11:00 AM", onPress: {})
                }
            }
        case .toast:
            VStack {
                Spacer()
                XdsToastBanner(message: "Saved to design system.", actionLabel: "Undo") {}
                    .padding(theme.space.s4)
            }
        }
    }
}
