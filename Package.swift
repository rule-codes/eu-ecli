// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "eu-ecli",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "EU ECLI", targets: ["EU ECLI"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ascii", branch: "main"),
        .package(url: "https://github.com/rule-codes/eu-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-3166-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-3166-2", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8601-1", branch: "main"),
    ],
    targets: [
        .target(
            name: "EU ECLI",
            dependencies: [
                .product(name: "ASCII", package: "ascii"),
                .product(name: "EU", package: "eu-publications"),
                .product(name: "ISO 3166-1", package: "iso-3166-1"),
                .product(name: "ISO 3166-2", package: "iso-3166-2"),
                .product(name: "ISO 8601-1", package: "iso-8601-1"),
            ]
        ),
        .testTarget(
            name: "EU ECLI Tests",
            dependencies: [
                .product(name: "ISO 8601-1", package: "iso-8601-1"),
                .product(name: "ISO 3166-1", package: "iso-3166-1"),
                .target(name: "EU ECLI"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
