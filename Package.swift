// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorNativePurchases",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "CapacitorNativePurchases",
            targets: ["PurchasesPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor-swift-pm.git", from: "8.0.0")
    ],
    targets: [
        .target(
            name: "PurchasesPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-swift-pm"),
                .product(name: "Cordova", package: "capacitor-swift-pm")
            ],
            path: "ios/Sources/PurchasesPlugin"),
        .testTarget(
            name: "PurchasesPluginTests",
            dependencies: ["PurchasesPlugin"],
            path: "ios/Tests/PurchasesPluginTests")
    ]
)