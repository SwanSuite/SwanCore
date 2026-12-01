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
