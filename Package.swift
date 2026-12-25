// swift-tools-version: 5.10

import PackageDescription

let package = Package(
    name: "TDStrategy",
    platforms: [.iOS(.v12)],
    products: [
        .library(name: "TDStrategy", targets: ["TDStrategy", "TDStrategyDependencies"])
    ],
    dependencies: [
        .package(url: "https://github.com/ThinkingDataAnalytics/TDRemoteConfig-iOS-SDK.git", exact: "1.3.4"),
        .package(url: "https://github.com/ThinkingDataAnalytics/TDContentUI-iOS-SDK.git", exact: "1.0.0")
    ],
    targets: [
        .binaryTarget(
            name: "TDStrategy",
            path: "TDStrategy/Classes/TDStrategy.xcframework"
        ),
        // 静态二进制目标无法直接声明依赖和资源，随产品一起交付。
        .target(
            name: "TDStrategyDependencies",
            dependencies: [
                .product(name: "TDRemoteConfig", package: "TDRemoteConfig-iOS-SDK"),
                .product(name: "TDContentUI", package: "TDContentUI-iOS-SDK")
            ],
            path: "TDStrategy",
            exclude: ["Classes"],
            sources: ["SwiftPM"],
            resources: [.copy("Resources/PrivacyInfo.xcprivacy")]
        )
    ]
)
