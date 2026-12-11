# Cache

`Cache<Key, Value>` wraps `NSCache` for `Hashable` keys and `Sendable` values. Subscript assignment to `nil` removes an entry. `clear()` removes all entries. The optional initializer callback receives values evicted by the cache.

`countLimit` sets the target item limit. Values conforming to `Costable` can use `totalCostLimit`. Set the cost limit before inserting values so their costs are recorded. Eviction timing follows `NSCache`.

## Reuse bytes between loads

Treat a cache miss as a normal result and reload from the original source. Limits are eviction hints. Several callers can miss at the same time, so coordinate the load separately if duplicate work matters.

```swift
import Foundation
import SwanCore

let cache = Cache<URL, Data>()
cache.countLimit = 32
cache.totalCostLimit = 2 * 1024 * 1024

func cachedData(at url: URL) throws -> Data {
    if let hit = cache[url] { return hit }
    let bytes = try Data(contentsOf: url)
    cache[url] = bytes
    return bytes
}
```

## Observe eviction

Pass a callback to observe values evicted by NSCache. The callback receives the value only. For a custom value, adopt `Costable` and provide an estimated cost in the same units as `totalCostLimit`.

```swift
import Foundation
import SwanCore

struct Thumbnail: Costable {
    let bytes: Data
    var cost: Int { bytes.count }
}

let cache = Cache<String, Thumbnail> { thumbnail in
    print("Evicted \(thumbnail.cost) bytes")
}
cache.totalCostLimit = 1024
cache["cover"] = Thumbnail(bytes: Data([1, 2, 3]))
cache["cover"] = nil
cache.clear()
```
