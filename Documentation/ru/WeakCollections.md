# Коллекции со слабыми ссылками

Конкурентный доступ к одной переменной со словарём требует внешней синхронизации, в том числе при чтении по ключу. Словарь соответствует `Sendable`, если `Value` соответствует `Sendable`.

`WeakDictionary<Key, Value>` хранит слабые ссылки на объекты. Чтение освобождённого значения возвращает `nil` и удаляет устаревшую запись. Чтение изменяет словарь, поэтому его нужно объявлять с `var`. Для явного удаления присвойте `nil` или вызовите `removeValue(forKey:)`.

`MapTable<Key, Value>` оборачивает `NSMapTable` для ключей и значений объектных типов. Фабричные методы задают сильные или слабые ссылки для каждой стороны.

```swift
var objects = WeakDictionary<String, NSObject>()
let object = NSObject()
objects["item"] = object
let value = objects["item"]
```

## Учёт объектов без удержания

Используйте `WeakReference` для одного объекта, `WeakSet` для проверки принадлежности к набору, а `WeakDictionary` для поиска по ключу-значению. `WeakSet` сравнивает хешируемые объекты по значению, остальные — по идентичности. Итератор получает снимок живых объектов. `MapTable` позволяет выбирать слабую сторону, когда и ключи, и значения являются объектами.

## HashableWeakReference

Используйте `HashableWeakReference`, когда для `Set` или словаря нужен хешируемый ключ, который не удерживает объект. Обёртка запоминает хеш при создании. Пока объекты живы, хешируемые объекты сравниваются по значению, остальные — по идентичности. Если оба объекта освобождены, сравниваются сохранённые хеш и идентификатор. Поскольку равенство может измениться при освобождении объекта, для обычного набора слабых ссылок с очисткой используйте `WeakSet`. Если храните обёртки в своей коллекции, удаляйте освободившиеся записи явно.

```swift
import SwanCore

final class Listener {}

var listener: Listener? = Listener()
var references = Set<HashableWeakReference<Listener>>()

if let listener {
    references.insert(HashableWeakReference(listener))
    references.insert(HashableWeakReference(listener))
}
print(references.count) // 1

listener = nil
print(references.first?.wrapped == nil) // true
references = references.filter { $0.wrapped != nil }
print(references.isEmpty) // true
```

## WeakDictionary с ключами-значениями

Ключ остаётся в словаре до явного удаления или чтения записи с освобождённым объектом. Пока объект должен находиться по ключу, удерживайте его вне словаря. Для явного удаления используйте `removeValue(forKey:)` или присвойте `nil`.

```swift
import SwanCore

final class Document {}

var documents = WeakDictionary<String, Document>()
var document: Document? = Document()
documents["draft"] = document
print(documents["draft"] != nil) // true
document = nil
print(documents["draft"] == nil) // true

let published = Document()
documents["published"] = published
documents.removeValue(forKey: "published")
print(documents["published"] == nil) // true
```

## MapTable с ключами-объектами

Выберите одну из четырёх фабрик. `strongToStrongObjects()` удерживает обе стороны, `weakToStrongObjects()` удерживает значение, `strongToWeakObjects()` удерживает ключ, а `weakToWeakObjects()` хранит обе стороны слабо. Присвойте `nil`, чтобы удалить одну запись, или вызовите `clear()`, чтобы удалить всё. Синхронизируйте параллельный доступ извне.

```swift
import Foundation
import SwanCore

final class Attachment: NSObject {}

let owner = NSObject()
let table = MapTable<NSObject, Attachment>.strongToWeakObjects()
autoreleasepool {
    let attachment = Attachment()
    table[owner] = attachment
    print(table[owner] != nil) // true
}
print(table[owner] == nil) // true

let retained = MapTable<NSObject, Attachment>.strongToStrongObjects()
retained[owner] = Attachment()
print(retained[owner] != nil) // true
retained[owner] = nil
retained.clear()
```

## WeakReference

Слабая ссылка позволяет получить объект, пока его удерживает другой владелец. `wrapped` возвращает optional. Раскройте его, чтобы удержать объект на время операции.

```swift
import SwanCore

final class Session {}
var session: Session? = Session()
let reference = WeakReference(session!)

print(reference.wrapped != nil) // true
session = nil
print(reference.wrapped == nil) // true
```

## WeakSet

Используйте слабый набор, если нужно проверять принадлежность объектов без их удержания. Итератор удерживает снимок живых элементов на время обхода. `count` и `isEmpty` учитывают живые элементы. Вставка удаляет освобождённые записи, а `removeDeallocated()` позволяет сделать это явно.

```swift
import SwanCore

final class Observer {
    let name: String
    init(_ name: String) { self.name = name }
}

var observers = WeakSet<Observer>()
let first = Observer("first")
let second = Observer("second")
var temporary: Observer? = Observer("temporary")

print(observers.insert(first).inserted) // true
print(observers.insert(first).inserted) // false
observers.insert(second)
if let temporary {
    observers.insert(temporary)
}

temporary = nil
print(observers.count) // 2
observers.removeDeallocated()
print(observers.map(\.name).sorted()) // ["first", "second"]

observers.remove(first)
print(observers.contains(first)) // false
observers.removeAll()
print(observers.isEmpty) // true
```
