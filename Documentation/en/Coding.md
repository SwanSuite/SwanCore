# Codable helpers

`Data.decode()` and `JSONDecoder.decode(_:)` infer the model from the result type. `Encodable.encode(encoder:)` returns JSON data. Decoder and encoder strategy methods configure the existing instance and return it for chaining.

Use `.convertFromSnakeCaseExtended` to decode snake-case keys and `.convertToScreamingSnakeCase` to encode uppercase snake-case keys. `.customizable(MyKey.self)` uses a custom `CodingKey`; conform to `CustomizableCodingKeyMapping` to provide a separate `mapped` key.

String helpers include `mapFirst(_:)`, `uppercasingFirst()`, `camelCasedSnake`, `pascalCasedSnake`, `camelCaseTo_SCREAMING_SNAKE` and `camelCaseTo_snake_Eating_Train`.

## Decode an API response and encode a payload

The two strategies can be configured independently. Use the same decoder for each payload with the same key and date conventions. Customize the strategy when the wire format contains exceptions to a naming convention.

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

## Override individual JSON keys

Conform the model’s `CodingKeys` to `CustomizableCodingKeyMapping` and return the wire key from `mapped`. During encoding, explicitly mapped keys take precedence over the strategy’s fallback. Here the legacy API gets lowercase snake-case keys even though the encoder’s fallback uses uppercase snake case. During decoding, the strategy receives incoming JSON keys, so a model’s `CodingKeys` conformance alone does not provide the reverse mapping.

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

## String case conversion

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

## Map incoming JSON keys

In decoding, the type passed to `customizable` receives the original input spelling in its initializer. Return a key with the spelling the model expects. Returning `nil` preserves the input key.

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

## Configure dates, bytes and nonfinite numbers

The encoder and decoder expose chaining methods for their Foundation strategies. Pair the settings on both sides when you control the payload format.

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
