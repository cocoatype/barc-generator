// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "BarcGenerator",
    defaultLocalization: "en",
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
            dependencies: [
                .target(name: "Barcodes"),
                .target(name: "BarcodeEncoding"),
            ],
            path: "Products/WebAssembly",
        ),
        .target(
            name: "BarcodeEncoding",
            dependencies: [
                .target(name: "Barcodes"),
                .target(name: "Geometry"),
            ],
            path: "Modules/BarcodeEncoding",
            sources: ["Sources"],
        ),
        .target(
            name: "Barcodes",
            dependencies: [
                .target(name: "Base64"),
            ],
            path: "Modules/Barcodes",
            sources: ["Sources"],
        ),
        .target(
            name: "Base64",
            path: "Modules/Base64",
            sources: ["Sources"]
        ),
        .target(
            name: "Geometry",
            path: "Modules/Geometry",
            sources: ["Sources"],
        )
    ]
)
