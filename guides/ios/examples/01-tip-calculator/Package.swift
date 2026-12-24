// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "TipCalculator",
    platforms: [.iOS(.v17), .macOS(.v14)],
    targets: [
        .executableTarget(name: "TipCalculator"),
        .testTarget(name: "TipCalculatorTests", dependencies: ["TipCalculator"]),
    ]
)
