![Logo](SwanCore.png)

[![Swift 6](https://img.shields.io/badge/Swift-6-52B1F4.svg)](https://www.swift.org/)
[![Swift Package Manager](https://img.shields.io/badge/Swift_Package_Manager-compatible-52B1F4.svg)](https://www.swift.org/documentation/package-manager/)
![Platforms](https://img.shields.io/badge/platforms-macOS_%7C_iOS_%7C_tvOS_%7C_watchOS-lightgrey.svg)
[![MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
![Repository Size](https://img.shields.io/github/repo-size/SwanSuite/SwanCore?color=lightgrey)
![GitHub release (latest by date)](https://img.shields.io/github/v/release/SwanSuite/SwanCore?color=52B1F4)

[![Русский](https://img.shields.io/badge/Language-%D0%A0%D1%83%D1%81%D1%81%D0%BA%D0%B8%D0%B9-52B1F4.svg)](README.ru.md)

SwanCore is a Swift package for data transformation, storage, synchronization, and app utilities.

## Requirements

Swift 6.0 or later. iOS 13, macOS 10.15, tvOS 13, and watchOS 6 or later. No external dependencies.

## Features

| Feature | API | Description |
| --- | --- | --- |
| [Empty values](Documentation/en/Emptiable.md) | `Emptiable`, `Blankable`, `~?`, `~!` | Empty values and fallbacks. |
| [Dictionary transformations](Documentation/en/DictionaryRawRepresentable.md) | `resolveRepresentation()` | Key and value transformations and raw-value conversion. |
| [Storage](Documentation/en/Storage.md) | `PersistentStorage`, `Storable` | File and UserDefaults storage. |
| [Coding](Documentation/en/Coding.md) | `Codable`, `CustomizableCodingKeyMapping` | JSON helpers and key conversion. |
| [Locks](Documentation/en/Locking.md) | `Locking`, `RWLocking` | Exclusive and read-write locks. |
| [Cache](Documentation/en/Cache.md) | `Cache`, `Costable` | Typed NSCache wrapper with eviction callbacks. |
| [Weak collections](Documentation/en/WeakDictionary.md) | `WeakDictionary`, `MapTable` | Collections with weak object references. |
| [Validation](Documentation/en/DataValidation.md) | `StringValidator`, `DataDetector` | Whole-string validation for emails, phone numbers and URLs. |
| [Localization](Documentation/en/Localization.md) | `String.localized`, `Bundle.UIKit` | Localized string lookup. |
| [Bundle metadata](Documentation/en/BundleMetadata.md) | `Bundle.appVersion`, `Bundle.appBuild` | Access to bundle metadata. |
| [Versions](Documentation/en/Version.md) | `CanonicalVersion`, `VersionFormatter` | Version comparison, formatting and parsing. |

## Installation

Add the package dependency.

```swift
dependencies: [
    .package(url: "https://github.com/SwanSuite/SwanCore", from: "1.0.0")
]
```

Add SwanCore to your target.

```swift
targets: [
    .target(
        name: "MyApplicationModule",
        dependencies: ["SwanCore"]
    )
]
```
