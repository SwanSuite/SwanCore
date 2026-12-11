# Пустые значения

- `Emptiable` предоставляет `isEmpty` и `isNotEmpty`.
- `Blankable` добавляет стандартное значение `.empty`. Для чисел это ноль.
- `value ~? fallback` вычисляет запасное значение только при `value.isEmpty`. Приоритет совпадает с `??`.
- `optional.orEmpty` и `optional~!` подставляют `.empty` только при `nil`.

```swift
let port = 0 ~? 8080
let title: String? = nil
let text = title.orEmpty
```

## Подстановка для пустого значения

Оператор `~?` срабатывает на пустых строках и коллекциях. Строка из пробелов считается непустой. `orEmpty` раскрывает optional и сохраняет любое значение, отличное от `nil`, в том числе пустое.

```swift
import Foundation
import SwanCore

let name = "" ~? "Guest"          // "Guest"
let spaces = " " ~? "Guest"       // " "
let suppliedTags: [String]? = nil
let tags = suppliedTags.orEmpty   // []
let visibleTags = tags ~? ["all"] // ["all"]
```

## Пустое значение для своего типа

Реализуйте `Emptiable` для ленивой подстановки. Добавьте `Blankable`, если для optional этого типа нужно каноническое значение вместо `nil`.

```swift
import SwanCore

struct SearchQuery: Blankable {
    let text: String
    var isEmpty: Bool { text.isEmpty }
    static let empty = SearchQuery(text: "")
}

let query: SearchQuery? = nil
let effective = query~! ~? SearchQuery(text: "swift")
print(effective.text) // swift
```
