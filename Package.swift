// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "MapLibre Native with Plugin API",
    products: [
        // Drop-in replacement for the standard MapLibre product: `import MapLibre`.
        .library(
            name: "MapLibre",
            targets: ["MapLibre"]),
        // Header-only C plugin API for plugin packages. Applications link `MapLibre`.
        .library(
            name: "MapLibrePluginApi",
            targets: ["MapLibrePluginApi"])
    ],
    dependencies: [
    ],
    targets: [
        .binaryTarget(
            name: "MapLibre",
            url: "https://github.com/maplibre/maplibre-native/releases/download/ios-v2026.11.2-globe/MapLibre.dynamic.plugins.xcframework.zip",
            checksum: "a9dda2e99626a3a7b10ea5ec8fe5cb066c1aba39875b013f296810f498355c1d"),
        .target(
            name: "MapLibrePluginApi",
            path: "Sources/MapLibrePluginApi")
    ]
)
