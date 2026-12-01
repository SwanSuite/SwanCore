# Кэш

`Cache<Key, Value>` оборачивает `NSCache` для ключей `Hashable` и значений `Sendable`. Присваивание `nil` через индекс удаляет запись. `clear()` удаляет все записи. Необязательный обработчик инициализатора получает значения, вытесняемые кэшем.

`countLimit` задаёт лимит числа записей. Для значений `Costable` доступен `totalCostLimit`. Задайте его до вставки, чтобы стоимость значений учитывалась. Момент вытеснения определяет `NSCache`.

```swift
let cache = Cache<String, Data>()
cache.totalCostLimit = 1024 * 1024
cache["avatar"] = avatarData
```
