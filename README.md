# XdsUI

The native iOS components of [xds](https://github.com/kjmin-dev/xds) in SwiftUI and UIKit: the same components,
variants, and tokens as its web, React Native, Compose, Flutter, and GPUI libraries, built with
zero third-party dependencies on iOS 17+.

```swift
import SwiftUI
import XdsThemes
import XdsUI

struct ContentView: View {
    var body: some View {
        XdsTheme(theme: .ocean) {
            VStack {
                XdsText("Welcome", variant: .title)
                XdsButton("Save", variant: .primary) {}
            }
        }
    }
}
```

- `XdsUI` holds the components, tokens, theme, defaults, labels, and UIKit hosting bridge.
- `XdsThemes` holds the built-in preset themes (`.indigo`, `.ocean`, `.forest`, `.plum`, `.sunset`).
- `XdsUIPreview` holds the design preview showcasing every token and component.

See [the Swift library guide](https://github.com/kjmin-dev/xds/blob/main/docs/swift-library.md).
