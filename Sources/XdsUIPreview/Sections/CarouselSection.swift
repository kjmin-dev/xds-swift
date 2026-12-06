import XdsUI
import SwiftUI

public struct CarouselSection: View {
  public init() {}
  public var body: some View {
    PreviewSection("Carousel", description: "Reports with paging controls.") {
      XdsCarousel(
        label: "Reports",
        items: [
          CarouselItem(id: "design", label: "Design") { XdsText("Design review") },
          CarouselItem(id: "release", label: "Release") { XdsText("Release notes") },
        ], loop: true)
    }
  }
}
