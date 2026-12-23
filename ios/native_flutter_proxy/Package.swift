// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "native_flutter_proxy",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "native-flutter-proxy", targets: ["native_flutter_proxy"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "native_flutter_proxy",
            dependencies: [],
            linkerSettings: [
                .linkedFramework("SystemConfiguration"),
                .linkedFramework("Network")
            ]
        )
    ]
)
