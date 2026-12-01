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
