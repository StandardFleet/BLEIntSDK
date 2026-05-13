// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "BLEIntSDK",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "BLEIntSDK",
            targets: ["BLEIntSDK"]
        )
    ],
    targets: [
        .target(
            name: "BLEIntSDK",
            dependencies: [
                "K1",
                "Logging",
                "secp256k1"
            ],
            path: "packages/sdk/ios/core/BLEIntSDK/Classes"
        ),
        .binaryTarget(
            name: "K1",
            path: "packages/sdk/ios/frameworks/K1.xcframework"
        ),
        .binaryTarget(
            name: "Logging",
            path: "packages/sdk/ios/frameworks/Logging.xcframework"
        ),
        .binaryTarget(
            name: "secp256k1",
            path: "packages/sdk/ios/frameworks/secp256k1.xcframework"
        ),
        .testTarget(
            name: "BLEIntSDKTests",
            dependencies: ["BLEIntSDK"],
            path: "packages/sdk/ios/core/BLEIntSDK/Tests/BLEIntSDKTests"
        )
    ]
)
