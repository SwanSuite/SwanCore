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

## Handle keys that collide

A transform can produce the same key from different inputs, for example when it lowercases keys. With `lazyCompactMapToDictionary`, the later entry in iteration order wins. Dictionary iteration order does not define business priority, so decide explicitly which record to keep if that matters.

```swift
import Foundation
import SwanCore

let fields = ["NAME": "Alex", "": "ignored", "COUNTRY": "CA"]
let normalized = fields.lazyCompactMapToDictionary { key, value in
    key.isEmpty ? nil : (key.lowercased(), value)
}
print(normalized["name"] as Any)
```

## Decode both dictionary fields

Use the named method when both fields have raw representations and the target types should be clear from the call. A record is dropped if either raw value fails to initialize its enum.

```swift
import SwanCore

enum Region: String { case north, south }
enum State: Int { case disabled, enabled }

let raw = ["north": 1, "south": 0, "unknown": 1]
let states = raw.compactMapKeysAndValuesFromRawValues(keys: Region.self, values: State.self)
let encoded: [String: Int] = states.mapKeysAndValuesToRawValues()
print(encoded["north"] == 1)     // true
print(encoded["unknown"] == nil) // true
```
