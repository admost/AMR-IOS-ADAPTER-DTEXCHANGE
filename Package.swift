// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "AMRAdapterDTExchange",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "AMRAdapterDTExchange",
            targets: ["AMRAdapterDTExchange"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/admost/AMR-IOS-SDK.git", from: "1.5.84"),
        .package(url: "https://github.com/inner-active/DTExchangeSDK-iOS-SPM.git", from: "8.5.0")
    ],
    targets: [
        .target(
            name: "AMRAdapterDTExchange",
            dependencies: [
                "AMRAdapterDTExchangeLib",
                .product(name: "DTExchangeSDK", package: "DTExchangeSDK-iOS-SPM"),
                .product(name: "AMRSDK", package: "AMR-IOS-SDK")
            ],
            path: "AMRAdapterDTExchange",
            exclude: ["Libs"],
            linkerSettings: [
                .linkedLibrary("c++")
            ]
        ),
        .binaryTarget(
            name: "AMRAdapterDTExchangeLib",
            url: "https://github.com/admost/AMR-IOS-ADAPTER-DTEXCHANGE/releases/download/8.5.0/AMRAdapterFyber.xcframework.zip",
            checksum: "7dc0c944ab7a3990a83ffc090e1659f614ec2fd3cfa26957aacfe5e421ab56ac"
        )
    ]
)
