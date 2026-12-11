# Версии

`CanonicalVersion` сравнивает major, minor и patch, затем стадию. Порядок стадий — `alpha < beta < rc < release`. Отсутствующая стадия означает релиз. Отсутствующие числовые компоненты сравниваются как ноль.

`.medium` используется по умолчанию и при разборе через `CanonicalVersion.init(_:)`. Формат выводит предварительную стадию и сборку вместе, если заданы обе. Номер итерации стадии без идентификатора этим форматом не представляется. Также доступны `.short`, `.long`, `.semVer` и `.appleBundle`.

В пользовательском шаблоне `%MJ`, `%MN`, `%P`, `%SI`, `%SV` и `%B` обозначают major, minor, patch, идентификатор стадии, её итерацию и сборку. Квадратные скобки задают необязательную группу. Символ `|` разделяет альтернативы. При форматировании ветка выводится, только если активна ровно одна. `parse(_:)` возвращает токены, если шаблон покрывает всю входную строку.

```swift
let stage = CanonicalVersionStage(identifier: .beta, version: 2, build: 42)
let version = CanonicalVersion(major: 1, minor: 2, patch: 3, stage: stage)
let text = version.formatted() // 1.2.3-beta.2 b42
let parsed = CanonicalVersion(text)
```

## Разбор версии с подходящим форматтером

Разбирайте пользовательский или готовый формат тем же форматтером, которым создали строку. Для сравнения преобразуйте полученные токены в модель. Канонические стадии сравнивают номер сборки после идентификатора и номера итерации. Форматы вроде `.short` опускают стадию и номер сборки.

```swift
import Foundation
import SwanCore

let formatter = try VersionFormatter(format: "%MJ.%MN.%P[ build %B]")
let tokens = formatter.parse("2.4.0 build 18")
let version = tokens.flatMap { CanonicalVersion(tokens: $0) }
print(version?.formatted(.short) as Any) // Optional("2.4.0")
let minimum = CanonicalVersion(major: 2, minor: 3)
let meetsMinimum = version.map { $0 >= minimum } ?? false
print(meetsMinimum) // true
```

## Версия без стадии

Используйте `Version<VoidVersionStage>` для идентификаторов, состоящих только из чисел. Выберите готовый форматтер под нужное строковое представление.

```swift
import SwanCore

let version = Version<VoidVersionStage>(major: 3, minor: 2, patch: 1)
print(version.formatted(.appleBundle)) // 3.2.1
print(version.value(for: "MJ") as Any)
```
