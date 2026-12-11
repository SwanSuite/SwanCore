# String validation

`EmailValidator`, `PhoneNumberValidator` and `LinkValidator` conform to `StringValidator`. Each has an ID for hashing and equality. A link validator can require a URL scheme.

`DataDetector.matchesEntireString(_:predicate:)` requires an `NSDataDetector` match spanning the full input. An optional predicate can further check the match.

```swift
let validator = try EmailValidator()
let valid = validator.validate("person@example.com")
```

## Check the entire field

Use a validator for a single field. To apply additional rules, inspect the detected result with the predicate. Link detection and a scheme check establish a string’s format; the check does not contact the URL or verify that the resource exists.

```swift
import Foundation
import SwanCore

let link = try LinkValidator(scheme: "https")
print(link.validate("https://example.com")) // true
print(link.validate("Visit https://example.com")) // false

let detector = try DataDetector(types: .link)
let isExampleLink = detector.matchesEntireString("https://example.com") {
    $0.url?.host == "example.com"
}
print(isExampleLink)
```

## Validate email and phone fields

The validators can be created once and reused for multiple inputs. Phone matching uses Foundation’s detector, so its accepted formats can vary with the system.

```swift
import SwanCore

let email = try EmailValidator(id: "signup.email")
let phone = try PhoneNumberValidator(id: "signup.phone")
print(email.validate("person@example.com"))
print(phone.validate("+1 415 555 2671"))
```
