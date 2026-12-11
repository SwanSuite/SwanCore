# Empty values

- `Emptiable` provides `isEmpty` and `isNotEmpty`.
- `Blankable` adds a canonical `.empty`. For numeric types it is zero.
- `value ~? fallback` evaluates the fallback only when `value.isEmpty`. It has the same precedence as `??`.
- `optional.orEmpty` and `optional~!` substitute `.empty` only for `nil`.

```swift
let port = 0 ~? 8080
let title: String? = nil
let text = title.orEmpty
```

## Choose a fallback for an empty value

Empty strings and collections trigger `~?`. Whitespace is still part of a string. `orEmpty` unwraps an optional and preserves its non-nil value even when that value is empty.

```swift
import Foundation
import SwanCore

let name = "" ~? "Guest"          // "Guest"
let spaces = " " ~? "Guest"       // " "
let suppliedTags: [String]? = nil
let tags = suppliedTags.orEmpty   // []
let visibleTags = tags ~? ["all"] // ["all"]
```

## Define an empty value for your type

Conform to `Emptiable` to support the lazy fallback operator. Add `Blankable` if an optional also needs a canonical replacement for `nil`.

```swift
import SwanCore

struct SearchQuery: Blankable {
    let text: String
    var isEmpty: Bool { text.isEmpty }
    static let empty = SearchQuery(text: "")
}

let query: SearchQuery? = nil
let effective = query~! ~? SearchQuery(text: "swift")
print(effective.text) // swift
```
