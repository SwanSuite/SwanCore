# Постоянное хранилище

У `PersistentStorage` два бэкенда. `FileStorage` хранит каждую запись в отдельном файле и записывает атомарно. Инициализатор создаёт заданный каталог. `UserDefaults` хранит записи как `Data`.

- `save(_:forKey:)`, `data(forKey:)` и `removeObject(forKey:)` используют переданный ключ напрямую.
- `store(_:forKey:)` и `retrieveObject(forKey:)` записывают и читают JSON по переданному ключу.
- `store(_:)` и `retrieveObject(id:)` используют `Storable.compositeKey(_:)` модели. Ключ по умолчанию включает имя типа и ID. Статический метод можно переопределить.
- `Storable` использует `dataCache`, если он задан, иначе вызывает `serialize()`. Для моделей `Codable` предусмотрены готовые сериализация и инициализатор на основе JSON.

```swift
struct Profile: Codable, Storable {
    let id: String
    let name: String
    var dataCache: Data? { nil }
}

let storage = try FileStorage(.cachesDirectory, path: "Profiles")
let profile = Profile(id: "42", name: "Alex")
try storage.store(profile)
let loaded: Profile? = try storage.retrieveObject(id: profile.id)
```

## Именованное хранилище настроек

Храните небольшие записи в наборе `UserDefaults`, а крупные данные в файлах. Чтение отсутствующего ключа возвращает `nil`. При чтении повреждённой JSON-записи декодер выбрасывает ошибку. В файловом хранилище ключи становятся компонентами пути, поэтому используйте управляемые приложением идентификаторы.

```swift
import Foundation
import SwanCore

if let preferences = UserDefaults(suiteName: "com.example.preferences") {
    let storage: any PersistentStorage = preferences
    try storage.store(["darkMode": true], forKey: "appearance")
    let settings: [String: Bool]? = try storage.retrieveObject(forKey: "appearance")
    print(settings?["darkMode"] as Any)
    try storage.removeObject(forKey: "appearance")
}
```

## Запись и чтение через модель

`save(for:to:)` и `load(id:from:)` используют переданный ключ напрямую. Для удаления передайте тот же ключ в хранилище. Вызовы `storage.store(draft)` и `storage.retrieveObject(id:)` автоматически используют составной ключ `Storable`. Если данные уже закодированы, используйте `save(_:forKey:)`.

```swift
import Foundation
import SwanCore

struct Draft: Codable, Storable {
    let id: String
    let body: String
    var dataCache: Data? { nil }
}

if let storage = UserDefaults(suiteName: "com.example.drafts") {
    let draft = Draft(id: "42", body: "Hello")
    try draft.save(for: draft.id, to: storage)
    print(try Draft.load(id: draft.id, from: storage)?.body as Any)
    try storage.removeObject(forKey: draft.id)
}
```
