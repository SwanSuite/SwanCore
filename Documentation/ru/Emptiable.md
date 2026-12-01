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
