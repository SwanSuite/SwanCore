# String validation

`EmailValidator`, `PhoneNumberValidator` and `LinkValidator` conform to `StringValidator`. Each has an ID for hashing and equality. A link validator can require a URL scheme.

`DataDetector.matchesEntireString(_:predicate:)` requires an `NSDataDetector` match spanning the full input. An optional predicate can further check the match.

```swift
let validator = try EmailValidator()
let valid = validator.validate("person@example.com")
```
