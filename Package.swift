// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "HelloAlpine",
    dependencies: [
        .package(url: "https://github.com/apple/swift-log", from: "1.6.0")
    ],
    targets: [
        .executableTarget(
            name: "HelloAlpine",
            dependencies: [
                .product(name: "Logging", package: "swift-log")
            ]
        ),
    ]
)
