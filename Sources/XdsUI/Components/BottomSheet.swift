import SwiftUI

/// Touch bottom sheet supporting solid and adaptive glass surfaces, spring drag-to-dismiss,
/// VoiceOver modal semantics, and glass sheet layer coordination.
public struct XdsBottomSheet<SheetContent: View>: View {
    @Binding private var open: Bool
    private let title: String?
    private let surface: Surface
    private let closeLabel: String?
    private let onClose: (() -> Void)?
    private let content: () -> SheetContent

    @Environment(\.xdsTheme) private var theme
    @Environment(\.xdsDefaults) private var defaults
    @Environment(\.xdsLabels) private var labels
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.layoutDirection) private var layoutDirection
    @Environment(\.xdsGlassBlurOverride) private var glassBlurOverride
    @Environment(\.xdsGlassSheetCoordinator) private var sheetCoordinator
    @Environment(\.xdsInlineOverlays) private var inlineOverlays

    public init(
        open: Binding<Bool>,
        title: String? = nil,
        surface: Surface = .solid,
        closeLabel: String? = nil,
        onClose: (() -> Void)? = nil,
        @ViewBuilder content: @escaping () -> SheetContent
    ) {
        self._open = open
        self.title = title
        self.surface = surface
        self.closeLabel = closeLabel
        self.onClose = onClose
        self.content = content
    }

    private func dismiss() {
        open = false
        onClose?()
    }

    public var body: some View {
        Color.clear
            .frame(width: 0, height: 0)
            .xdsOverlayPresentation(
                isPresented: open,
                inline: inlineOverlays,
                theme: theme,
                defaults: defaults,
                labels: labels,
                colorScheme: colorScheme,
                layoutDirection: layoutDirection,
                glassBlurOverride: glassBlurOverride,
                sheetCoordinator: sheetCoordinator
            ) {
                XdsBottomSheetOverlay(
                    title: title,
                    surface: surface,
                    closeLabel: closeLabel ?? labels.close,
                    onDismiss: dismiss,
                    content: content
                )
            }
    }
}

/// Reusable visual sheet container shared by `XdsBottomSheet` and inline preview captures.
public struct XdsBottomSheetOverlay<SheetContent: View>: View {
    private let title: String?
    private let surface: Surface
    private let closeLabel: String
    private let onDismiss: () -> Void
    private let content: () -> SheetContent

    @Environment(\.xdsTheme) private var theme
    @Environment(\.xdsGlassSheetCoordinator) private var sheetCoordinator
    @State private var dragOffset: CGFloat = 0

    public init(
        title: String? = nil,
        surface: Surface = .solid,
        closeLabel: String = "Close",
        onDismiss: @escaping () -> Void,
        @ViewBuilder content: @escaping () -> SheetContent
    ) {
        self.title = title
        self.surface = surface
        self.closeLabel = closeLabel
        self.onDismiss = onDismiss
        self.content = content
    }

    public var body: some View {
        let c = theme.colors
        let corner = theme.radius.xl

        ZStack(alignment: .bottom) {
            c.scrim
                .ignoresSafeArea()
                .onTapGesture(perform: onDismiss)
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(closeLabel)
                .accessibilityAddTraits(.isButton)
                .accessibilityAction { onDismiss() }

            let sheetBody = VStack(alignment: .leading, spacing: 0) {
                VStack(spacing: theme.space.s2) {
                    Capsule()
                        .fill(c.sheetHandle)
                        .frame(width: theme.space.s10, height: theme.space.s1)
                        .padding(.top, theme.space.s2_5)
                        .accessibilityHidden(true)

                    if let title {
                        HStack(spacing: theme.space.s2) {
                            XdsText(title, variant: .heading, tone: .primary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .accessibilityAddTraits(.isHeader)
                            XdsIconButton(
                                icon: .x,
                                label: closeLabel,
                                variant: .ghost,
                                size: .sm,
                                action: onDismiss
                            )
                        }
                        .padding(.horizontal, theme.space.s4)
                        .padding(.bottom, theme.space.s2)
                    } else {
                        Spacer().frame(height: theme.space.s1)
                    }
                }
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
                .gesture(dragGesture)

                content()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom, theme.space.s4)

            Group {
                switch surface {
                case .solid:
                    let shape = UnevenRoundedRectangle(
                        topLeadingRadius: corner,
                        bottomLeadingRadius: 0,
                        bottomTrailingRadius: 0,
                        topTrailingRadius: corner,
                        style: .continuous
                    )
                    sheetBody
                        .background(shape.fill(c.sheetBackground))
                        .clipShape(shape)
                        .xdsShadow(theme.shadow.overlay)
                case .glass:
                    GlassPanel(cornerRadius: corner, topCornersOnly: true, sheet: true) {
                        sheetBody
                    }
                }
            }
            .offset(y: max(0, dragOffset))
            .accessibilityElement(children: .contain)
            .accessibilityAddTraits(.isModal)
            .accessibilityAction(.escape) { onDismiss() }
        }
        .onAppear { sheetCoordinator?.sheetAppeared() }
        .onDisappear { sheetCoordinator?.sheetDisappeared() }
    }

    private var dragGesture: some Gesture {
        DragGesture(minimumDistance: 4)
            .onChanged { value in
                if value.translation.height > 0 {
                    dragOffset = value.translation.height
                }
            }
            .onEnded { value in
                if value.translation.height > 80 || value.predictedEndTranslation.height > 160 {
                    onDismiss()
                } else {
                    withAnimation(theme.defaultSpring) {
                        dragOffset = 0
                    }
                }
            }
    }
}
