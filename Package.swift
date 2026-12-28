// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "CohortwireSDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "CohortwireSDK", targets: ["CohortwireSDK"])
    ],
    targets: [
        .binaryTarget(
            name: "CohortwireSDK",
            url: "https://github.com/tangotreelabs/ios-cohortwire-sdk/releases/download/v0.3.1/CohortwireSDK.xcframework.zip",
            checksum: "1661b5269f58682eef4e59f52f623f4e33c767a91dd58f889c5a55489c7657c7"
        )
    ]
)
