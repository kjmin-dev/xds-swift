import XdsUI
import SwiftUI

public struct RatingSection: View {
  public init() {}
  public var body: some View {
    PreviewSection("Rating", description: "Star ratings in full and half steps.") {
      XdsRating(label: "Review", allowHalf: true)
      XdsRating(
        label: "Average", value: .constant(3.5), allowHalf: true, size: .sm, readOnly: true)
      XdsRating(label: "Unavailable", value: .constant(2), size: .lg, disabled: true)
    }
  }
}
