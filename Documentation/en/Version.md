# Versions

`CanonicalVersion` compares major, minor and patch numbers, then the stage. Stages are ordered `alpha < beta < rc < release`. A missing stage represents a release. Missing numeric components compare as zero.

`.medium` is the default formatter and the format accepted by `CanonicalVersion.init(_:)`. It includes prerelease and build when both are present. A stage iteration without an identifier cannot be represented in this format. Other presets are `.short`, `.long`, `.semVer` and `.appleBundle`.

Custom patterns use `%MJ`, `%MN`, `%P`, `%SI`, `%SV` and `%B` for major, minor, patch, stage identifier, stage iteration and build. Brackets enclose optional groups. A `|` separates alternatives. Formatting emits an alternative only when exactly one branch is active. `parse(_:)` returns captured tokens if the pattern consumes the entire input.

```swift
let stage = CanonicalVersionStage(identifier: .beta, version: 2, build: 42)
let version = CanonicalVersion(major: 1, minor: 2, patch: 3, stage: stage)
let text = version.formatted() // 1.2.3-beta.2 b42
let parsed = CanonicalVersion(text)
```

## Use a matching formatter to parse a version

Parse custom or preset formats with the same formatter used to write them. Convert the resulting tokens to a model if you need comparison. Canonical stages also compare build numbers after identifier and iteration. Presets such as `.short` omit stage and build fields.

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

## Represent a version without a stage

Use `Version<VoidVersionStage>` for identifiers that contain only numeric components. Format it with a preset that matches the representation you need.

```swift
import SwanCore

let version = Version<VoidVersionStage>(major: 3, minor: 2, patch: 1)
print(version.formatted(.appleBundle)) // 3.2.1
print(version.value(for: "MJ") as Any)
```
