# Persistent storage

`PersistentStorage` has two backends. `FileStorage` stores each record in a file and writes atomically. Its initializer creates the configured directory. `UserDefaults` stores records as `Data`.

- `save(_:forKey:)`, `data(forKey:)` and `removeObject(forKey:)` use the supplied key directly.
- `store(_:forKey:)` and `retrieveObject(forKey:)` encode and decode JSON under the supplied key.
- `store(_:)` and `retrieveObject(id:)` use the model’s `Storable.compositeKey(_:)`. The default key includes the type name and ID. Override the static method to customize the key.
- `Storable` uses `dataCache` when present and calls `serialize()` otherwise. A `Codable` model can use the provided JSON serialization and initializer.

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
