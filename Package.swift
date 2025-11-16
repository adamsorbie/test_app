// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "MindfulCBT",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "MindfulCBT",
            targets: ["MindfulCBT"]
        )
    ],
    dependencies: [],
    targets: [
        .target(
            name: "MindfulCBT",
            dependencies: [],
            path: "MindfulCBT"
        )
    ]
)
