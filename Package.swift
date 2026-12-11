// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "SwanCore",
    defaultLocalization: "en",
    platforms: [
        .macOS(.v10_15),
        .iOS(.v13),
        .tvOS(.v13),
        .watchOS(.v6)
    ],
    products: [
        .library(name: "SwanCore", targets: ["SwanCore"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "SwanCore",
            dependencies: [],
            path: "Sources"
        ),
        .testTarget(
            name: "SwanCoreTests",
            dependencies: ["SwanCore"],
            path: "Tests"
        )
    ]
)
