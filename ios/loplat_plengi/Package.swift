// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "loplat_plengi",
    platforms: [
        .iOS(.v14),
    ],
    products: [
        .library(name: "loplat-plengi", targets: ["loplat_plengi"]),
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(
            url: "https://github.com/loplat/loplat-ios-spm-message.git",
            exact: "1.5.23"
        ),
    ],
    targets: [
        .target(
            name: "loplat_plengi",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "MiniPlengi", package: "loplat-ios-spm-message"),
            ]
        ),
    ]
)
