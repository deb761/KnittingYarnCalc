// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "KnittingYarnCalcCore",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "KnittingYarnCalcCore", targets: ["KnittingYarnCalcCore"])
    ],
    targets: [
        .target(name: "KnittingYarnCalcCore")
    ]
)
