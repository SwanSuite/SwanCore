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
