import SwiftUI

/// A hairline rule separating adjacent sections or rows.
public struct XdsDivider: View {
    @Environment(\.xdsTheme) private var theme

    public init() {}

    public var body: some View {
        Rectangle()
            .fill(theme.colors.borderDefault)
            .frame(height: theme.border.widthThin)
            .accessibilityHidden(true)
    }
}
