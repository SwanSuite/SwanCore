![Logo](SwanCore.png)

[![Swift 6](https://img.shields.io/badge/Swift-6-52B1F4.svg)](https://www.swift.org/)
[![Swift Package Manager](https://img.shields.io/badge/Swift_Package_Manager-compatible-52B1F4.svg)](https://www.swift.org/documentation/package-manager/)
![Platforms](https://img.shields.io/badge/platforms-macOS_%7C_iOS_%7C_tvOS_%7C_watchOS-lightgrey.svg)
[![MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
![Repository Size](https://img.shields.io/github/repo-size/SwanSuite/SwanCore?color=lightgrey)
![GitHub release (latest by date)](https://img.shields.io/github/v/release/SwanSuite/SwanCore?color=52B1F4)

[![English](https://img.shields.io/badge/Language-English-EBAC73.svg)](README.md)

SwanCore — пакет Swift для преобразования и хранения данных, синхронизации и прикладных задач.

## Требования

Swift 6.0 или новее. iOS 13, macOS 10.15, tvOS 13 и watchOS 6 или новее. Внешних зависимостей нет.

## Возможности

| Возможность | API | Назначение |
| --- | --- | --- |
| [Пустые значения](Documentation/ru/Emptiable.md) | `Emptiable`, `Blankable`, `~?`, `~!` | Пустые значения и подстановки. |
| [Преобразования словарей](Documentation/ru/DictionaryRawRepresentable.md) | `resolveRepresentation()` | Преобразование ключей, значений и представлений `rawValue`. |
| [Хранилище](Documentation/ru/Storage.md) | `PersistentStorage`, `Storable` | Хранение в файлах и UserDefaults. |
| [Кодирование](Documentation/ru/Coding.md) | `Codable`, `CustomizableCodingKeyMapping` | Работа с JSON и преобразование ключей. |
| [Блокировки](Documentation/ru/Locking.md) | `Locking`, `RWLocking` | Эксклюзивные блокировки и блокировки чтения и записи. |
| [Кэш](Documentation/ru/Cache.md) | `Cache`, `Costable` | Типизированная обёртка NSCache с обработчиком вытеснения. |
| [Коллекции со слабыми ссылками](Documentation/ru/WeakDictionary.md) | `WeakDictionary`, `MapTable` | Хранение объектов по слабым ссылкам. |
| [Валидация](Documentation/ru/DataValidation.md) | `StringValidator`, `DataDetector` | Проверка email, телефонов и ссылок по всей строке. |
| [Локализация](Documentation/ru/Localization.md) | `String.localized`, `Bundle.UIKit` | Поиск локализованных строк. |
| [Метаданные бандла](Documentation/ru/BundleMetadata.md) | `Bundle.appVersion`, `Bundle.appBuild` | Доступ к метаданным бандла. |
| [Версии](Documentation/ru/Version.md) | `CanonicalVersion`, `VersionFormatter` | Сравнение, форматирование и разбор версий. |

## Установка

Добавьте зависимость пакета.

```swift
dependencies: [
    .package(url: "https://github.com/SwanSuite/SwanCore", from: "1.0.0")
]
```

Подключите SwanCore к целевому модулю.

```swift
targets: [
    .target(
        name: "MyApplicationModule",
        dependencies: ["SwanCore"]
    )
]
```
