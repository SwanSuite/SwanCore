# Кэш

`Cache<Key, Value>` оборачивает `NSCache` для ключей `Hashable` и значений `Sendable`. Присваивание `nil` через индекс удаляет запись. `clear()` удаляет все записи. Необязательный обработчик инициализатора получает значения, вытесняемые кэшем.

`countLimit` задаёт лимит числа записей. Для значений `Costable` доступен `totalCostLimit`. Задайте его до вставки, чтобы стоимость значений учитывалась. Момент вытеснения определяет `NSCache`.

## Повторное использование загруженных данных

Считайте отсутствие значения в кэше обычным результатом и перечитывайте данные из источника. Лимиты служат подсказками для вытеснения. Несколько вызовов могут одновременно получить промах. Если повторная загрузка нежелательна, координируйте её отдельно.

```swift
import Foundation
import SwanCore

let cache = Cache<URL, Data>()
cache.countLimit = 32
cache.totalCostLimit = 2 * 1024 * 1024

func cachedData(at url: URL) throws -> Data {
    if let hit = cache[url] { return hit }
    let bytes = try Data(contentsOf: url)
    cache[url] = bytes
    return bytes
}
```

## Обработчик вытеснения

Передайте обработчик, если нужно получать значения, вытесненные NSCache. Обработчик получает только значение. Для своего типа реализуйте `Costable` и возвращайте стоимость в тех же единицах, что и `totalCostLimit`.

```swift
import Foundation
import SwanCore

struct Thumbnail: Costable {
    let bytes: Data
    var cost: Int { bytes.count }
}

let cache = Cache<String, Thumbnail> { thumbnail in
    print("Evicted \(thumbnail.cost) bytes")
}
cache.totalCostLimit = 1024
cache["cover"] = Thumbnail(bytes: Data([1, 2, 3]))
cache["cover"] = nil
cache.clear()
```
