// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "FlowCore",
    platforms: [.macOS("27.0")],
    products: [
        .library(name: "FlowCore", targets: ["FlowCore"])
    ],
    dependencies: [
        .package(url: "https://github.com/groue/GRDB.swift.git", exact: "7.12.1")
    ],
    targets: [
        .target(
            name: "FlowCore",
            dependencies: [.product(name: "GRDB", package: "GRDB.swift")]
        ),
        .testTarget(
            name: "FlowCoreTests",
            dependencies: ["FlowCore", .product(name: "GRDB", package: "GRDB.swift")]
        ),
    ]
)
