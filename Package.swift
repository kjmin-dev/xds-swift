// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "XdsUI",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "XdsUI",
            targets: ["XdsUI"]
        ),
        .library(
            name: "XdsThemes",
            targets: ["XdsThemes"]
        ),
        .library(
            name: "XdsUIPreview",
            targets: ["XdsUIPreview"]
        ),
    ],
    targets: [
        .target(
            name: "XdsUI",
            path: "Sources/XdsUI"
        ),
        .target(
            name: "XdsThemes",
            dependencies: ["XdsUI"],
            path: "Sources/XdsThemes"
        ),
        .target(
            name: "XdsUIPreview",
            dependencies: ["XdsUI"],
            path: "Sources/XdsUIPreview"
        ),
    ]
)
