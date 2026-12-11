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

## Use a named preferences store

Store small records in a `UserDefaults` suite and larger payloads in files. A missing key returns `nil` when retrieving; decoding an existing malformed JSON record throws. File storage keys become path components, so use identifiers you control as keys.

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

## Save and load through the model

`save(for:to:)` and `load(id:from:)` use the supplied key directly. Pass that same key when deleting the record. Use `storage.store(draft)` and `storage.retrieveObject(id:)` to use `Storable`’s composite key automatically. Use raw `save(_:forKey:)` when the payload is already encoded.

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
