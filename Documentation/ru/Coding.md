# Расширения Codable

`Data.decode()` и `JSONDecoder.decode(_:)` выводят тип модели из типа результата. `Encodable.encode(encoder:)` возвращает JSON в виде `Data`. Методы настройки стратегий меняют текущий кодировщик или декодировщик и возвращают его для цепочки вызовов.

`.convertFromSnakeCaseExtended` декодирует ключи в snake_case, а `.convertToScreamingSnakeCase` кодирует ключи в SCREAMING_SNAKE_CASE. `.customizable(MyKey.self)` использует пользовательский `CodingKey`. Чтобы задать отдельный ключ `mapped`, реализуйте `CustomizableCodingKeyMapping`.

Строковые методы и свойства включают `mapFirst(_:)`, `uppercasingFirst()`, `camelCasedSnake`, `pascalCasedSnake`, `camelCaseTo_SCREAMING_SNAKE` и `camelCaseTo_snake_Eating_Train`.

## Чтение ответа API и подготовка запроса

Стратегии декодирования и кодирования задаются отдельно. Повторно используйте декодер для данных с одинаковыми правилами ключей и дат. Если у формата обмена есть исключения из правил именования, задайте собственную стратегию.

```swift
import Foundation
import SwanCore

struct Account: Codable {
    let displayName: String
}

let data = Data(#"{"display_name":"Alex"}"#.utf8)
let decoder = JSONDecoder().keyDecodingStrategy(.convertFromSnakeCaseExtended)
let account: Account = try decoder.decode(data)
let encoder = JSONEncoder(.convertToScreamingSnakeCase)
let payload = try account.encode(encoder: encoder)
print(String(decoding: payload, as: UTF8.self)) // {"DISPLAY_NAME":"Alex"}
```

## Явное соответствие ключей JSON

Добавьте `CustomizableCodingKeyMapping` к `CodingKeys` модели и возвращайте внешний ключ из `mapped`. При кодировании явное соответствие имеет приоритет над стандартным преобразованием стратегии. В примере старый API получает ключи в нижнем snake_case, хотя кодировщик по умолчанию использует верхний регистр. При декодировании стратегия получает входные ключи JSON, поэтому одного соответствия `CodingKeys` модели этому протоколу для обратного преобразования недостаточно.

```swift
import Foundation
import SwanCore

struct LegacyProfile: Encodable {
    let displayName: String
    let accountID: Int

    private enum WireKey: String, CodingKey {
        case screenName = "screen_name"
        case accountID = "account_id"
    }

    private enum CodingKeys: String, CustomizableCodingKeyMapping {
        case displayName
        case accountID

        var mapped: any CodingKey {
            switch self {
            case .displayName: return WireKey.screenName
            case .accountID: return WireKey.accountID
            }
        }
    }
}

let encoder = JSONEncoder(.convertToScreamingSnakeCase)
encoder.outputFormatting = .sortedKeys
let json = try LegacyProfile(displayName: "Alex", accountID: 42).encode(encoder: encoder)
print(String(decoding: json, as: UTF8.self))
// {"account_id":42,"screen_name":"Alex"}
```

## Преобразование регистра строк

```swift
import SwanCore

"swanKit".mapFirst { $0.uppercased() }              // "SwanKit"
"swanKit".uppercasingFirst()                        // "SwanKit"
"user_profile".snakeComponents                     // ["user", "profile"]
"user_profile".pascalCasedSnake                     // "UserProfile"
"user_profile".camelCasedSnake                      // "userProfile"
"userProfile".camelCaseTo_snake_Eating_Train         // "user_Profile"
"userProfile".camelCaseTo_SCREAMING_SNAKE            // "USER_PROFILE"
String.Transcoding.snakeToPascalCase("user_profile") // "UserProfile"
String.Transcoding.snakeToCamelCase("user_profile")  // "userProfile"
```

## Преобразование входных ключей JSON

При декодировании тип из `customizable` получает исходное написание ключа в инициализаторе. Верните ключ с именем, которое ожидает модель. Если вернуть `nil`, сохранится исходный ключ.

```swift
import Foundation
import SwanCore

struct ProfileResponse: Decodable {
    let displayName: String
    let age: Int
}

enum IncomingKey: String, CodingKey {
    case displayName

    init?(stringValue: String) {
        guard stringValue == "screen_name" else { return nil }
        self = .displayName
    }
}

let decoder = JSONDecoder().keyDecodingStrategy(.customizable(IncomingKey.self))
let data = Data(#"{"screen_name":"Alex","age":42}"#.utf8)
let profile: ProfileResponse = try decoder.decode(data)
print(profile.displayName) // Alex
print(profile.age)         // 42
```

## Настройка дат, байтов и нечисловых значений

У кодировщика и декодировщика есть цепочки настройки стратегий Foundation. Если формат данных задаёте вы, используйте согласованные параметры записи и чтения.

```swift
import Foundation
import SwanCore

struct Sample: Codable {
    let date: Date
    let bytes: Data
    let reading: Double
}

let encoder = JSONEncoder()
    .dateEncodingStrategy(.secondsSince1970)
    .dataEncodingStrategy(.base64)
    .nonConformingFloatEncodingStrategy(.convertToString(
        positiveInfinity: "inf", negativeInfinity: "-inf", nan: "nan"
    ))
let decoder = JSONDecoder()
    .dateDecodingStrategy(.secondsSince1970)
    .dataDecodingStrategy(.base64)
    .nonConformingFloatDecodingStrategy(.convertFromString(
        positiveInfinity: "inf", negativeInfinity: "-inf", nan: "nan"
    ))

let input = Sample(date: Date(timeIntervalSince1970: 0), bytes: Data([1, 2]), reading: .infinity)
let data = try input.encode(encoder: encoder)
let output: Sample = try data.decode(decoder: decoder)
print(output.reading.isInfinite) // true
```
