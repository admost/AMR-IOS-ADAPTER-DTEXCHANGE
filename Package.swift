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
        .package(url: "https://github.com/inner-active/DTExchangeSDK-iOS-SPM.git", from: "8.5.1")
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
            url: "https://github.com/admost/AMR-IOS-ADAPTER-DTEXCHANGE/releases/download/8.5.1/AMRAdapterFyber.xcframework.zip",
            checksum: "4bbdb12b315209a469b96000d421d1f18d350090c88414377351948ed1c822b6"
        )
    ]
)
