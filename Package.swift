// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WhiteguruCapacitorPluginVideoEditor",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "WhiteguruCapacitorPluginVideoEditor",
            targets: ["VideoEditorPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "VideoEditorPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/VideoEditorPlugin"),
        .testTarget(
            name: "VideoEditorPluginTests",
            dependencies: ["VideoEditorPlugin"],
            path: "ios/Tests/VideoEditorPluginTests")
    ]
)
