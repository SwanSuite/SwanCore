# Расширения Codable

`Data.decode()` и `JSONDecoder.decode(_:)` выводят тип модели из типа результата. `Encodable.encode(encoder:)` возвращает JSON в виде `Data`. Методы настройки стратегий меняют текущий кодировщик или декодировщик и возвращают его для цепочки вызовов.

`.convertFromSnakeCaseExtended` декодирует ключи в snake_case, а `.convertToScreamingSnakeCase` кодирует ключи в SCREAMING_SNAKE_CASE. `.customizable(MyKey.self)` использует пользовательский `CodingKey`. Чтобы задать отдельный ключ `mapped`, реализуйте `CustomizableCodingKeyMapping`.

Строковые методы и свойства включают `mapFirst(_:)`, `uppercasingFirst()`, `camelCasedSnake`, `pascalCasedSnake`, `camelCaseTo_SCREAMING_SNAKE` и `camelCaseTo_snake_Eating_Train`.

```swift
let decoder = JSONDecoder().keyDecodingStrategy(.convertFromSnakeCaseExtended)
let profile: Profile = try decoder.decode(data)
let payload = try profile.encode(encoder: JSONEncoder(.convertToScreamingSnakeCase))
```
