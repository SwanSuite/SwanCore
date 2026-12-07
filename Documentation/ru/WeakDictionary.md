# WeakDictionary

Конкурентный доступ к одной переменной со словарём требует внешней синхронизации, в том числе при чтении по ключу. Словарь соответствует `Sendable`, если `Value` соответствует `Sendable`.

`WeakDictionary<Key, Value>` хранит слабые ссылки на объекты. Чтение освобождённого значения возвращает `nil` и удаляет устаревшую запись. Чтение изменяет словарь, поэтому его нужно объявлять с `var`. Для явного удаления присвойте `nil` или вызовите `removeValue(forKey:)`.

`MapTable<Key, Value>` оборачивает `NSMapTable` для ключей и значений объектных типов. Фабричные методы задают сильные или слабые ссылки для каждой стороны.

```swift
var objects = WeakDictionary<String, NSObject>()
let object = NSObject()
objects["item"] = object
let value = objects["item"]
```
