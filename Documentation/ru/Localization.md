# Локализация

Свойство `String.localized` ищет строку в основном бандле. Метод `String.localized(_:value:table:)` позволяет выбрать бандл, запасное значение и таблицу. Методы `Bundle.localized` принимают ключ локализации аргументом. `Bundle.UIKit` предоставляет доступ к ресурсам UIKit на iOS и tvOS.

`Bundle.fetchLocalizableStrings()` читает стандартный ресурс `Localizable.strings` бандла в словарь.

```swift
let title = "settings.title".localized
let label = "settings.cancel".localized(.main, value: "Cancel", table: "Settings")
```
