# Метаданные бандла

Статические свойства `Bundle.appExecutable`, `appName`, `appDisplayName`, `appVersion` и `appBuild` читают основной бандл. Если значение отсутствует, возвращается пустая строка. При отсутствии отображаемого имени используется имя бандла.

Для конкретного бандла используйте опциональные свойства `executable`, `name`, `displayName`, `shortVersion` и `buildNumber`.

## Строка для экрана «О приложении»

Статические свойства подходят для метаданных приложения. У фреймворка или бандла ресурсов могут быть собственные версия и номер сборки. Читайте их через свойства экземпляра и учитывайте отсутствие ключей.

```swift
import Foundation
import SwanCore

let appName = Bundle.appDisplayName
let version = Bundle.appVersion
let build = Bundle.appBuild
print("\(appName) \(version) (\(build))")

let bundle = Bundle.main
let bundleVersion = bundle.shortVersion ?? "Unknown"
print(bundleVersion)
```
