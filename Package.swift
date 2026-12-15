// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "iOS-SSP-Teads-SPM",
    platforms: [.iOS(.v14)],
    products: [
        .library(
            name: "AdMixerMediationTeads",
            targets: ["iOS_SSP_Teads_SPM"]
        ),
    ],
    dependencies: [
        // SSP AdMixerMediation SDK
        .package(
            url: "https://github.com/Nasmedia-Tech/iOS-SSP-Mediation-SPM.git",
            from: "2.7.0"
        )
    ],
    targets: [
        .target(
            name: "iOS_SSP_Teads_SPM",
            dependencies: [
                "AdMixerMediationTeadsBinary",
                "TeadsSDK",
                "OMSDK_Teads",
                .product(name: "AdMixerMediation",
                         package: "ios-ssp-mediation-spm")
            ],
            path: "Sources/iOS-SSP-Teads-SPM"
        ),
        .binaryTarget(
            name: "AdMixerMediationTeadsBinary",
            url: "https://github.com/Nasmedia-Tech/iOS-SSP-Teads-SPM/releases/download/1.1.3/AdMixerMediationTeads1.1.3.xcframework.zip",
            checksum: "4dbcef6ce3a9553328d3cf3beae4cb3ad099e044a5e98b47b4a37f4b74412794"
        ),
        .binaryTarget(
            name: "TeadsSDK", //Teads v6.2.0
            path: "Frameworks/TeadsSDK.xcframework"
        ),
        .binaryTarget(
            name: "OMSDK_Teads",
            path: "Frameworks/OMSDK_Teads.xcframework"
        )
    ]
)
