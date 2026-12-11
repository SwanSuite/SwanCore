# Bundle metadata

The static properties `Bundle.appExecutable`, `appName`, `appDisplayName`, `appVersion` and `appBuild` read the main bundle. Missing values return an empty string. The display name falls back to the bundle name.

For a specific bundle, use the optional properties `executable`, `name`, `displayName`, `shortVersion` and `buildNumber`.

## Build an About screen label

Use the static properties when describing the app. A framework or resource bundle can carry its own version and build metadata. Read those from the instance and handle missing keys.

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
