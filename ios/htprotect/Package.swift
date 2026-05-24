// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "htprotect",
    platforms: [
        .iOS("12.0")
    ],
    products: [
        .library(name: "htprotect", targets: ["htprotect"])
    ],
    dependencies: [],
    targets: [
        .binaryTarget(
            name: "RiskPerception",
            path: "Frameworks/RiskPerception.xcframework"
        ),
        .target(
            name: "htprotect",
            dependencies: ["RiskPerception"],
            path: "Sources/htprotect",
            publicHeadersPath: "include",
            linkerSettings: [
                .linkedFramework("AdSupport"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreTelephony"),
                .linkedFramework("SystemConfiguration"),
                .linkedLibrary("c++")
            ]
        )
    ]
)
