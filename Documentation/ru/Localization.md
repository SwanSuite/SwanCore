# Локализация

Свойство `String.localized` ищет строку в основном бандле. Метод `String.localized(_:value:table:)` позволяет выбрать бандл, запасное значение и таблицу. Методы `Bundle.localized` принимают ключ локализации аргументом. `Bundle.UIKit` предоставляет доступ к ресурсам UIKit на iOS и tvOS.

`Bundle.fetchLocalizableStrings()` читает стандартный ресурс `Localizable.strings` бандла в словарь.

```swift
let title = "settings.title".localized
let label = "settings.cancel".localized(.main, value: "Cancel", table: "Settings")
```

## Форматирование локализованных строк

Передайте резервный шаблон и аргументы форматирования. Типы аргументов должны совпадать в резервном и переведённом шаблонах. Для собственных ресурсов таргета SwiftPM явно передавайте бандл ресурсов этого таргета.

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

## Другой бандл и ресурсы UIKit

Используйте `Bundle.localized`, когда бандл уже выбран. Поиск ресурсов UIKit доступен на iOS и tvOS.

```swift
import Foundation
import SwanCore

let title = Bundle.main.localized("settings.title", value: "Settings", table: "Settings")
let strings = try Bundle.main.fetchLocalizableStrings()

#if os(iOS) || os(tvOS)
let cancel = "Cancel".localized(.UIKit, value: "Cancel")
#endif
```
