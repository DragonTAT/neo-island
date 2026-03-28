// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "NeoIsland",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(
            name: "NeoIsland",
            path: "Sources/NeoIsland"
        )
    ]
)
