// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "BarcGenerator",
    defaultLocalization: "en",
    platforms: [.macOS(.v15)],
    products: [
        .executable(
            name: "Server", 
            targets: [
                "Server",
            ],
        ),
        .executable(
            name: "WebAssembly",
            targets: [
                "WebAssembly",
            ],
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/Arclite/swift-qrcode-generator.git", branch: "swift-embedded"),
        .package(url: "https://github.com/hummingbird-project/hummingbird.git", from: "2.0.0"),
    ],
    targets: [
        .executableTarget(
            name: "Server",
            dependencies: [
                .target(name: "BarcodeEncoding"),
                .target(name: "BarcodeFormats"),
                .target(name: "BarcodeImageRendering"),
                .target(name: "Barcodes"),
                .target(name: "Geometry"),
                .product(name: "Hummingbird", package: "hummingbird"),
            ],
            path: "Products/Server",
            sources: ["Sources"],
        ),
        .executableTarget(
            name: "WebAssembly",
            dependencies: [
                .target(name: "BarcodeEncoding"),
                .target(name: "BarcodeFormats"),
                .target(name: "BarcodeImageRendering"),
                .target(name: "Barcodes"),
            ],
            path: "Products/WebAssembly",
            sources: ["Sources"],
            linkerSettings: [
                .linkedLibrary("swiftUnicodeDataTables", .when(configuration: .release)),
            ],
        ),

        // Modules

        moduleTarget(
            name: "BarcodeEncoding",
            dependencies: [
                .target(name: "Barcodes"),
                .target(name: "Geometry"),
                .product(name: "QRCodeGenerator", package: "swift-qrcode-generator"),
            ],
        ),
        moduleTarget(name: "BarcodeFormats"),
        moduleTarget(
            name: "BarcodeImageRendering",
            dependencies: [
                .target(name: "BarcodeEncoding"),
                .target(name: "Geometry"),
            ],
        ),
        moduleTarget(
            name: "Barcodes",
            dependencies: [
                .target(name: "Base64"),
            ],
        ),
        moduleTarget(name: "Base64"),
        moduleTarget(name: "Geometry"),

        // Tests

        moduleTestTarget(name: "BarcodeEncoding"),
        moduleTestTarget(name: "Barcodes"),
    ]
)

func moduleTarget(
    name: String,
    dependencies: [Target.Dependency] = [],
) -> Target {
    return Target.target(
        name: name,
        dependencies: dependencies,
        path: "Modules/\(name)",
        exclude: ["Tests"],
        sources: ["Sources"],
    )
}

func moduleTestTarget(
    name: String,
    dependencies: [Target.Dependency] = [],
) -> Target {
    return Target.testTarget(
        name: name + "Tests",
        dependencies: dependencies + [.target(name: name)],
        path: "Modules/\(name)",
        exclude: ["Sources"],
        sources: ["Tests"],
    )
}
