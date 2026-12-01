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
