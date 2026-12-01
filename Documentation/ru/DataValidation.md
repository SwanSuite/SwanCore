# Валидация строк

`EmailValidator`, `PhoneNumberValidator` и `LinkValidator` реализуют `StringValidator`. ID используется для хеширования и сравнения. Для ссылок можно требовать конкретную схему URL.

`DataDetector.matchesEntireString(_:predicate:)` проверяет, что совпадение `NSDataDetector` занимает всю строку. Необязательный предикат может дополнительно проверить результат.

```swift
let validator = try EmailValidator()
let valid = validator.validate("person@example.com")
```
