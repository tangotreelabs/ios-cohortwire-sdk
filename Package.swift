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
            url: "https://github.com/tangotreelabs/ios-cohortwire-sdk/releases/download/v0.3.0/CohortwireSDK.xcframework.zip",
            checksum: "e94da54179a4f9b1240a7067aa7695a39466da03800f0ddff01c5f0d5081dfa7"
        )
    ]
)
