# WeakDictionary

Concurrent access to the same dictionary variable requires external synchronization, including lookups. The dictionary conforms to `Sendable` when `Value` conforms to `Sendable`.

`WeakDictionary<Key, Value>` holds object values weakly. A lookup returns `nil` for a released value and removes the stale entry. A lookup is mutating, so the dictionary must be declared with `var`. Assign `nil` or call `removeValue(forKey:)` to remove an entry explicitly.

`MapTable<Key, Value>` wraps `NSMapTable` for object keys and values. Its factory methods select strong or weak references for each side.

```swift
var objects = WeakDictionary<String, NSObject>()
let object = NSObject()
objects["item"] = object
let value = objects["item"]
```
