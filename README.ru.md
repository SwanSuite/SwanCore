![Logo](SwanCore.png)

SwanCore — пакет Swift для преобразования и хранения данных, синхронизации и прикладных задач.

[![Swift 6](https://img.shields.io/badge/Swift-6-F49124.svg)](https://www.swift.org/)
[![Swift Package Manager](https://img.shields.io/badge/Swift_Package_Manager-compatible-52B1F4.svg)](https://www.swift.org/documentation/package-manager/)
[![Platforms](https://img.shields.io/badge/platforms-macOS_%7C_iOS_%7C_tvOS_%7C_watchOS-52B1F4.svg)](#требования)
![Repository Size](https://img.shields.io/github/repo-size/SwanSuite/SwanCore?color=lightgray)
[![GitHub release](https://img.shields.io/github/v/release/SwanSuite/SwanCore?color=52B1F4)](https://github.com/SwanSuite/SwanCore/releases)

[![English](https://img.shields.io/badge/Language-English-EBAC73.svg)](README.md)

## Требования

Swift 6.0 или новее. Внешних зависимостей нет.

| Платформа | Минимальная версия |
| --- | ---: |
| iOS | 13 |
| macOS | 10.15 |
| tvOS | 13 |
| watchOS | 6 |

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

## Возможности

| Возможность | API | Назначение |
| --- | --- | --- |
| [Пустые значения](Documentation/ru/Emptiable.md) | `Emptiable`, `Blankable`, `~?`, `~!` | Пустые значения и подстановки. |
| [Преобразования словарей](Documentation/ru/DictionaryRawRepresentable.md) | `resolveRepresentation()` | Преобразование ключей, значений и представлений `rawValue`. |
| [Хранилище](Documentation/ru/Storage.md) | `PersistentStorage`, `Storable` | Хранение в файлах и UserDefaults. |
| [Кодирование](Documentation/ru/Coding.md) | `Codable`, `CustomizableCodingKeyMapping` | Работа с JSON и преобразование ключей. |
| [Блокировки](Documentation/ru/Locking.md) | `Locking`, `RWLocking` | Эксклюзивные блокировки и блокировки чтения и записи. |
| [Кэш](Documentation/ru/Cache.md) | `Cache`, `Costable` | Типизированная обёртка NSCache с обработчиком вытеснения. |
| [Коллекции со слабыми ссылками](Documentation/ru/WeakCollections.md) | `WeakReference`, `HashableWeakReference`, `WeakSet`, `WeakDictionary`, `MapTable` | Хранение объектов по слабым ссылкам. |
| [Валидация](Documentation/ru/DataValidation.md) | `StringValidator`, `DataDetector` | Проверка email, телефонов и ссылок по всей строке. |
| [Локализация](Documentation/ru/Localization.md) | `String.localized`, `Bundle.UIKit` | Поиск локализованных строк. |
| [Метаданные бандла](Documentation/ru/BundleMetadata.md) | `Bundle.appVersion`, `Bundle.appBuild` | Доступ к метаданным бандла. |
| [Версии](Documentation/ru/Version.md) | `CanonicalVersion`, `VersionFormatter` | Сравнение, форматирование и разбор версий. |
