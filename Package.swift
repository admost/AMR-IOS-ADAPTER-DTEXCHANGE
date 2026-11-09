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
        .package(url: "https://github.com/inner-active/DTExchangeSDK-iOS-SPM.git", from: "8.5.2")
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
            url: "https://github.com/admost/AMR-IOS-ADAPTER-DTEXCHANGE/releases/download/8.5.2/AMRAdapterFyber.xcframework.zip",
            checksum: "6ede866996063a2c109d42cf34ba9735d0e41620c7e362e224aa46ec9dffaa5a"
        )
    ]
)
