// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Mazewar",
    platforms: [.macOS(.v14)],
    products: [
        .executable(name: "MazewarApp", targets: ["MazewarApp"])
    ],
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-docc-plugin.git", from: "1.5.0")
    ],
    targets: [
        .target(name: "MazewarCore"),
        .executableTarget(
            name: "MazewarApp",
            dependencies: ["MazewarCore"],
            linkerSettings: [.linkedFramework("MultipeerConnectivity")]
        ),
        .testTarget(name: "MazewarCoreTests", dependencies: ["MazewarCore"])
    ]
)
