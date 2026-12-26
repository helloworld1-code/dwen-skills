// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "TaskList",
    platforms: [.macOS(.v14)],
    targets: [
        .executableTarget(name: "TaskList"),
        .testTarget(name: "TaskListTests", dependencies: ["TaskList"]),
    ]
)
