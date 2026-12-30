// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "BilanzCore",
    platforms: [.macOS("27.0")],
    products: [
        .library(name: "BilanzCore", targets: ["BilanzCore"])
    ],
    dependencies: [
        .package(url: "https://github.com/groue/GRDB.swift.git", exact: "7.12.1")
    ],
    targets: [
        .target(
            name: "BilanzCore",
            dependencies: [.product(name: "GRDB", package: "GRDB.swift")]
        ),
        .testTarget(
            name: "BilanzCoreTests",
            dependencies: ["BilanzCore", .product(name: "GRDB", package: "GRDB.swift")]
        ),
    ]
)
