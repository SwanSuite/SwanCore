# Dictionary transformations

`mapKeys` and `compactMapKeys` change keys and preserve values. `compactMapKeysAndValues` also unwraps optional values and drops entries whose key transform or value is `nil`. `mapToDictionary` and `compactMapToDictionary` transform both fields. The eager transforms require unique output keys. `lazyCompactMapToDictionary` avoids an intermediate array and overwrites earlier values when output keys collide.

`resolveRepresentation()` selects a conversion from the source and result types. Named methods select the conversion at the call site and accept metatypes where needed. Reconstruction drops entries if `init(rawValue:)` fails for either field. Overloads that unwrap values drop `nil` entries.

```swift
enum Status: Int { case pending, active }

let source: [String: Int?] = ["ready": 1, "invalid": 99, "missing": nil]
let inferred: [String: Status] = source.resolveRepresentation()
let explicit = source.compactMapValuesFromRawValues(as: Status.self)
let raw = explicit.mapValuesToRawValues()
```
