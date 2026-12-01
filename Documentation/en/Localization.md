# Localization

Use `String.localized` for the main bundle or `String.localized(_:value:table:)` to select a bundle, fallback and table. The `Bundle.localized` methods take the localization key as an argument. `Bundle.UIKit` gives access to UIKit resources on iOS and tvOS.

`Bundle.fetchLocalizableStrings()` reads the bundle’s default `Localizable.strings` resource as a dictionary.

```swift
let title = "settings.title".localized
let label = "settings.cancel".localized(.main, value: "Cancel", table: "Settings")
```
