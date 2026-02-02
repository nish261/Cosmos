// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CosmicOS",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(
            name: "CosmicOS",
            targets: ["CosmicOS"]
        )
    ],
    dependencies: [
        // Add Swiss Ephemeris wrapper in Phase 2
        // .package(url: "https://github.com/example/SwissEphemeris", from: "1.0.0"),
    ],
    targets: [
        .executableTarget(
            name: "CosmicOS",
            dependencies: [],
            path: "CosmicOS/Sources",
            resources: [
                .process("Resources")
            ]
        )
    ]
)
