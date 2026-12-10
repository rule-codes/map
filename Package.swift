// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "map",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [
        .library(name: "Map", targets: ["Map"]),
        .library(name: "Map Test Support", targets: ["Map Test Support"]),
    ],
    targets: [
        .target(name: "Map"),
        .target(
            name: "Map Test Support",
            dependencies: [.target(name: "Map")],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Map Tests",
            dependencies: [.target(name: "Map"), .target(name: "Map Test Support")],
            path: "Tests/Map Tests"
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
