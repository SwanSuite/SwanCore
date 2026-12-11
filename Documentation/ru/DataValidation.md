# Валидация строк

`EmailValidator`, `PhoneNumberValidator` и `LinkValidator` реализуют `StringValidator`. ID используется для хеширования и сравнения. Для ссылок можно требовать конкретную схему URL.

`DataDetector.matchesEntireString(_:predicate:)` проверяет, что совпадение `NSDataDetector` занимает всю строку. Необязательный предикат может дополнительно проверить результат.

```swift
let validator = try EmailValidator()
let valid = validator.validate("person@example.com")
```

## Проверка поля целиком

Используйте валидатор для отдельного поля. Если нужны дополнительные правила, проверьте результат распознавания в предикате. Распознавание ссылки и проверка схемы проверяют формат строки без обращения к адресу.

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

## Проверка email и телефона

Создайте валидаторы один раз и переиспользуйте их для разных строк. Форматы телефонов распознаёт детектор Foundation, поэтому набор поддерживаемых форматов может зависеть от системы.

```swift
import SwanCore

let email = try EmailValidator(id: "signup.email")
let phone = try PhoneNumberValidator(id: "signup.phone")
print(email.validate("person@example.com"))
print(phone.validate("+1 415 555 2671"))
```
