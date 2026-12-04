// swift-tools-version: 6.1
// This is a Skip (https://skip.dev) package.
import PackageDescription

let package = Package(
    name: "skip-fuse-bridged-protocol-repro",
    defaultLocalization: "en",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "ReproApp", type: .dynamic, targets: ["ReproApp"]),
        .library(name: "ReproLib", type: .dynamic, targets: ["ReproLib"]),
        .library(name: "GreeterLib", type: .dynamic, targets: ["GreeterLib"]),
    ],
    dependencies: [
        .package(url: "https://github.com/skiptools/skip.git", from: "1.9.24"),
        .package(url: "https://github.com/skiptools/skip-fuse-ui.git", from: "1.0.0"),
        .package(url: "https://github.com/skiptools/skip-foundation.git", from: "1.0.0"),
        .package(url: "https://github.com/skiptools/skip-fuse.git", from: "1.0.0"),
    ],
    targets: [
        // Native (Skip Fuse) app module
        .target(name: "ReproApp", dependencies: [
            "ReproLib",
            .product(name: "SkipFuseUI", package: "skip-fuse-ui")
        ], resources: [.process("Resources")], plugins: [.plugin(name: "skipstone", package: "skip")]),
        // Transpiled (Skip Lite) module, bridged to native Swift
        .target(name: "ReproLib", dependencies: [
            "GreeterLib",
            .product(name: "SkipFoundation", package: "skip-foundation")
        ], plugins: [.plugin(name: "skipstone", package: "skip")]),
        // Native (Skip Fuse) module, bridged to Kotlin
        .target(name: "GreeterLib", dependencies: [
            .product(name: "SkipFuse", package: "skip-fuse")
        ], plugins: [.plugin(name: "skipstone", package: "skip")]),
    ]
)

if (Context.environment["SKIP_BRIDGE"] ?? "0") != "0" {
    package.dependencies += [.package(url: "https://github.com/skiptools/skip-bridge.git", "0.0.0"..<"2.0.0")]
    package.targets.first(where: { $0.name == "ReproLib" })?.dependencies += [.product(name: "SkipBridge", package: "skip-bridge")]
}
