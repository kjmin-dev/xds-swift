import SwiftUI

public enum AlertDialogTone: String, Sendable, Equatable, Hashable, CaseIterable {
    case `default`
    case danger
}

/// Confirmation dialog requiring an explicit confirm or cancel decision.
public struct XdsAlertDialog: View {
    private let open: Bool
    private let title: String
    private let description: String?
    private let tone: AlertDialogTone?
    private let confirmLabel: String?
    private let cancelLabel: String?
    private let loading: Bool
    private let onConfirm: (() -> Void)?
    private let onCancel: (() -> Void)?
    private let onOpenChange: ((Bool) -> Void)?

    @Environment(\.xdsLabels) private var labels
    @Environment(\.xdsDefaults) private var defaults

    public init(
        open: Bool,
        title: String,
        description: String? = nil,
        tone: AlertDialogTone? = nil,
        confirmLabel: String? = nil,
        cancelLabel: String? = nil,
        loading: Bool = false,
        onConfirm: (() -> Void)? = nil,
        onCancel: (() -> Void)? = nil,
        onOpenChange: ((Bool) -> Void)? = nil
    ) {
        self.open = open
        self.title = title
        self.description = description
        self.tone = tone
        self.confirmLabel = confirmLabel
        self.cancelLabel = cancelLabel
        self.loading = loading
        self.onConfirm = onConfirm
        self.onCancel = onCancel
        self.onOpenChange = onOpenChange
    }

    private func handleCancel() {
        guard !loading else { return }
        onCancel?()
        onOpenChange?(false)
    }

    public var body: some View {
        let resolvedTone = tone ?? defaults.alertDialog.tone ?? .default
        let binding = Binding<Bool>(
            get: { open },
            set: { next in
                if !next {
                    handleCancel()
                } else {
                    onOpenChange?(true)
                }
            }
        )

        XdsDialog(
            open: binding,
            title: title,
            description: description,
            dismissible: false,
            onClose: handleCancel
        ) {
            EmptyView()
        } actions: {
            XdsButton(
                cancelLabel ?? labels.cancel,
                variant: .secondary,
                disabled: loading
            ) {
                handleCancel()
            }
            XdsButton(
                confirmLabel ?? labels.confirm,
                variant: resolvedTone == .danger ? .danger : .primary,
                loading: loading
            ) {
                onConfirm?()
            }
        }
    }
}
