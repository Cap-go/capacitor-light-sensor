// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorLightSensor",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorLightSensor",
            targets: ["CapgoLightSensorPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapgoLightSensorPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapgoLightSensorPlugin"),
        .testTarget(
            name: "CapgoLightSensorPluginTests",
            dependencies: ["CapgoLightSensorPlugin"],
            path: "ios/Tests/CapgoLightSensorPluginTests")
    ]
)
