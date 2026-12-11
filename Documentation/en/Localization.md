# Localization

Use `String.localized` for the main bundle or `String.localized(_:value:table:)` to select a bundle, fallback and table. The `Bundle.localized` methods take the localization key as an argument. `Bundle.UIKit` gives access to UIKit resources on iOS and tvOS.

`Bundle.fetchLocalizableStrings()` reads the bundle’s default `Localizable.strings` resource as a dictionary.

```swift
let title = "settings.title".localized
let label = "settings.cancel".localized(.main, value: "Cancel", table: "Settings")
```

## Format localized strings

Pass a fallback template and format arguments. The fallback and translated entry should agree on argument types. When translating a SwiftPM target’s own resources, pass that target’s resource bundle explicitly.

```swift
import Foundation
import SwanCore

let message = "cart.count".localized(
    .main,
    value: "Items: %d",
    table: "Cart",
    locale: .current,
    with: 3
)
print(message)
```

## Use another bundle or UIKit resources

Use `Bundle.localized` when you already have the bundle at hand. UIKit bundle lookup is available on iOS and tvOS.

```swift
import Foundation
import SwanCore

let title = Bundle.main.localized("settings.title", value: "Settings", table: "Settings")
let strings = try Bundle.main.fetchLocalizableStrings()

#if os(iOS) || os(tvOS)
let cancel = "Cancel".localized(.UIKit, value: "Cancel")
#endif
```
