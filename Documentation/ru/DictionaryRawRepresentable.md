# Преобразования словарей

`mapKeys` и `compactMapKeys` меняют ключи и сохраняют значения. `compactMapKeysAndValues` также разворачивает опциональные значения и пропускает записи, если преобразование ключа или исходное значение даёт `nil`. `mapToDictionary` и `compactMapToDictionary` преобразуют оба поля. Обычные методы требуют уникальных ключей результата. `lazyCompactMapToDictionary` обходится без промежуточного массива и при совпадении ключей перезаписывает предыдущее значение.

`resolveRepresentation()` выбирает преобразование по типам источника и результата. Именованные методы выбирают преобразование в месте вызова и при необходимости принимают метатипы. При восстановлении запись пропускается, если `init(rawValue:)` не смог создать ключ или значение. Перегрузки с разворачиванием значений пропускают `nil`.

```swift
enum Status: Int { case pending, active }

let source: [String: Int?] = ["ready": 1, "invalid": 99, "missing": nil]
let inferred: [String: Status] = source.resolveRepresentation()
let explicit = source.compactMapValuesFromRawValues(as: Status.self)
let raw = explicit.mapValuesToRawValues()
```

## Обработка совпадающих ключей

Преобразование может дать одинаковый ключ для разных записей, например при переводе ключей в нижний регистр. `lazyCompactMapToDictionary` сохраняет значение, встреченное позже при обходе. Если важен приоритет записей, задайте его явно, поскольку порядок обхода словаря не определяет этот приоритет.

```swift
import Foundation
import SwanCore

let fields = ["NAME": "Alex", "": "ignored", "COUNTRY": "CA"]
let normalized = fields.lazyCompactMapToDictionary { key, value in
    key.isEmpty ? nil : (key.lowercased(), value)
}
print(normalized["name"] as Any)
```

## Преобразование ключей и значений словаря

Именованный метод позволяет указать целевые типы обоих полей прямо в вызове. Запись пропускается, если хотя бы один `rawValue` не соответствует своему перечислению.

```swift
import SwanCore

enum Region: String { case north, south }
enum State: Int { case disabled, enabled }

let raw = ["north": 1, "south": 0, "unknown": 1]
let states = raw.compactMapKeysAndValuesFromRawValues(keys: Region.self, values: State.self)
let encoded: [String: Int] = states.mapKeysAndValuesToRawValues()
print(encoded["north"] == 1)     // true
print(encoded["unknown"] == nil) // true
```
