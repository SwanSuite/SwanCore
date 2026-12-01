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
