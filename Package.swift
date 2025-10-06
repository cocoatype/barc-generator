// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "BarcGenerator",
    platforms: [.macOS(.v15)],
    products: [
        .executable(
            name: "WebAssembly",
            targets: [
                "WebAssembly",
            ],
        ),
    ],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "WebAssembly",
            path: "Products/WebAssembly",
        ),
    ]
)
