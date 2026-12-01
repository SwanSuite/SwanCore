# Cache

`Cache<Key, Value>` wraps `NSCache` for `Hashable` keys and `Sendable` values. Subscript assignment to `nil` removes an entry. `clear()` removes all entries. The optional initializer callback receives values evicted by the cache.

`countLimit` sets the target item limit. Values conforming to `Costable` can use `totalCostLimit`. Set the cost limit before inserting values so their costs are recorded. Eviction timing follows `NSCache`.

```swift
let cache = Cache<String, Data>()
cache.totalCostLimit = 1024 * 1024
cache["avatar"] = avatarData
```
