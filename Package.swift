// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "translating",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Translating", targets: ["Translating"]),
        .library(name: "Translating Dependencies", targets: ["Translating Dependencies"]),
        .library(
            name: "Translating Foundation Integration",
            targets: ["Translating Foundation Integration"]
        ),
    ],
    traits: [
        .trait(
            name: "Dependencies",
            description: "Translating Dependencies: the current language and languages as dependencies"
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-bcp-47", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-639", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-3166", branch: "main"),
        .package(url: "https://github.com/rule-codes/dependencies", branch: "main"),
    ],
    targets: [
        .target(
            name: "Translating",
            dependencies: [
                .product(name: "IETF BCP 47", package: "ietf-bcp-47"),
                .product(name: "ISO 639", package: "iso-639"),
                .product(name: "ISO 3166", package: "iso-3166"),
            ]
        ),
        .testTarget(
            name: "Translating Tests",
            dependencies: [
                .target(name: "Translating")
            ]
        ),

        .target(
            name: "Translating Dependencies",
            dependencies: [
                .target(name: "Translating"),
                .product(name: "Dependencies", package: "dependencies"),
            ]
        ),
        .testTarget(
            name: "Translating Dependencies Tests",
            dependencies: [
                .target(name: "Translating Dependencies"),
                .target(name: "Translating"),
                .product(name: "Dependencies", package: "dependencies"),
                .product(name: "Dependencies Test Support", package: "dependencies"),
            ]
        ),

        .target(
            name: "Translating Foundation Integration",
            dependencies: [
                .target(name: "Translating"),
                .target(name: "Translating Dependencies"),
            ]
        ),
        .testTarget(
            name: "Translating Foundation Integration Tests",
            dependencies: [
                .target(name: "Translating Foundation Integration"),
                .target(name: "Translating Dependencies"),
                .target(name: "Translating"),
                .product(name: "Dependencies", package: "dependencies"),
                .product(name: "Dependencies Test Support", package: "dependencies"),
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
