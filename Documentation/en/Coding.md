# Codable helpers

`Data.decode()` and `JSONDecoder.decode(_:)` infer the model from the result type. `Encodable.encode(encoder:)` returns JSON data. Decoder and encoder strategy methods configure the existing instance and return it for chaining.

Use `.convertFromSnakeCaseExtended` to decode snake-case keys and `.convertToScreamingSnakeCase` to encode uppercase snake-case keys. `.customizable(MyKey.self)` uses a custom `CodingKey`; conform to `CustomizableCodingKeyMapping` to provide a separate `mapped` key.

String helpers include `mapFirst(_:)`, `uppercasingFirst()`, `camelCasedSnake`, `pascalCasedSnake`, `camelCaseTo_SCREAMING_SNAKE` and `camelCaseTo_snake_Eating_Train`.

```swift
let decoder = JSONDecoder().keyDecodingStrategy(.convertFromSnakeCaseExtended)
let profile: Profile = try decoder.decode(data)
let payload = try profile.encode(encoder: JSONEncoder(.convertToScreamingSnakeCase))
```
