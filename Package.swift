// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "iOSMediationAdapters",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "GAM-DIO-Adapter",
            type: .static,
            targets: ["DIOGAMAdapter"]
        ),
        .library(
            name: "GAM-DIO-Adapter-WithoutFBAudienceNetwork",
            type: .static,
            targets: ["DIOGAMAdapterNoFAN"]
        ),
        .library(
            name: "AppLovin-DIO-Adapter",
            type: .static,
            targets: ["DIOAppLovinAdapter"]
        ),
        .library(
            name: "AppLovin-DIO-Adapter-WithoutFBAudienceNetwork",
            type: .static,
            targets: ["DIOAppLovinAdapterNoFAN"]
        ),
        .library(
            name: "IronSource-DIO-Adapter",
            type: .static,
            targets: ["DIOIronSourceAdapter"]
        ),
        .library(
            name: "IronSource-DIO-Adapter-WithoutFBAudienceNetwork",
            type: .static,
            targets: ["DIOIronSourceAdapterNoFAN"]
        ),
        .library(
            name: "TopOn-DIO-Adapter",
            type: .static,
            targets: ["DIOTopOnAdapter"]
        ),
        .library(
            name: "TopOn-DIO-Adapter-WithoutFBAudienceNetwork",
            type: .static,
            targets: ["DIOTopOnAdapterNoFAN"]
        ),
        .library(
            name: "TradPlus-DIO-Adapter",
            type: .static,
            targets: ["DIOTradPlusAdapter"]
        ),
        .library(
            name: "TradPlus-DIO-Adapter-WithoutFBAudienceNetwork",
            type: .static,
            targets: ["DIOTradPlusAdapterNoFAN"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git",
            "12.0.0"..<"14.0.0"
        ),
        .package(
            url: "https://github.com/displayio/DIOSDK.git",
            from: "4.8.4"
        ),
        .package(
            url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git",
            "12.0.0"..<"14.0.0"
        ),
        .package(
            url: "https://github.com/ironsource-mobile/Unity-Mediation-iAds-Swift-Package",
            from: "9.0.0"
        ),
        .package(
            url: "https://github.com/topon-packages/TPNiOS_SPM.git",
            from: "6.5.94"
        ),
        .package(
            url: "https://github.com/topon-packages/TPNMediationAdxSmartdigimktAdapter_SPM.git",
            from: "60587.2.10"
        ),
        .package(
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM.git",
            from: "15.20.0"
        )
    ],
    targets: [
        .target(
            name: "DIOGAMAdapter",
            dependencies: [
                .product(
                    name: "GoogleMobileAds",
                    package: "swift-package-manager-google-mobile-ads"
                ),
                .product(
                    name: "DIOSDK",
                    package: "DIOSDK"
                )
            ],
            path: "GAM",
            publicHeadersPath: "."
        ),
        .target(
            name: "DIOGAMAdapterNoFAN",
            dependencies: [
                .product(
                    name: "GoogleMobileAds",
                    package: "swift-package-manager-google-mobile-ads"
                ),
                .product(
                    name: "DIOSDK-WithoutFBAudienceNetwork",
                    package: "DIOSDK"
                )
            ],
            path: "GAM-NOFAN",
            publicHeadersPath: "."
        ),
        .target(
            name: "DIOAppLovinAdapter",
            dependencies: [
                .product(
                    name: "AppLovinSDK",
                    package: "AppLovin-MAX-Swift-Package"
                ),
                .product(
                    name: "DIOSDK",
                    package: "DIOSDK"
                )
            ],
            path: "AppLovin",
            publicHeadersPath: "."
        ),
        .target(
            name: "DIOAppLovinAdapterNoFAN",
            dependencies: [
                .product(
                    name: "AppLovinSDK",
                    package: "AppLovin-MAX-Swift-Package"
                ),
                .product(
                    name: "DIOSDK-WithoutFBAudienceNetwork",
                    package: "DIOSDK"
                )
            ],
            path: "AppLovin-NOFAN",
            publicHeadersPath: "."
        ),
        .target(
            name: "DIOIronSourceAdapter",
            dependencies: [
                .product(
                    name: "UnityMediationSDK",
                    package: "Unity-Mediation-iAds-Swift-Package"
                ),
                .product(
                    name: "DIOSDK",
                    package: "DIOSDK"
                )
            ],
            path: "IronSource",
            publicHeadersPath: "."
        ),
        .target(
            name: "DIOIronSourceAdapterNoFAN",
            dependencies: [
                .product(
                    name: "UnityMediationSDK",
                    package: "Unity-Mediation-iAds-Swift-Package"
                ),
                .product(
                    name: "DIOSDK-WithoutFBAudienceNetwork",
                    package: "DIOSDK"
                )
            ],
            path: "IronSource-NOFAN",
            publicHeadersPath: "."
        ),
        .target(
            name: "DIOTopOnAdapter",
            dependencies: [
                .product(
                    name: "TPNiOS",
                    package: "TPNiOS_SPM"
                ),
                .product(
                    name: "TPNMediationAdxSmartdigimktAdapter",
                    package: "TPNMediationAdxSmartdigimktAdapter_SPM"
                ),
                .product(
                    name: "DIOSDK",
                    package: "DIOSDK"
                )
            ],
            path: "TopOn",
            publicHeadersPath: "."
        ),
        .target(
            name: "DIOTopOnAdapterNoFAN",
            dependencies: [
                .product(
                    name: "TPNiOS",
                    package: "TPNiOS_SPM"
                ),
                .product(
                    name: "TPNMediationAdxSmartdigimktAdapter",
                    package: "TPNMediationAdxSmartdigimktAdapter_SPM"
                ),
                .product(
                    name: "DIOSDK-WithoutFBAudienceNetwork",
                    package: "DIOSDK"
                )
            ],
            path: "TopOn-NOFAN",
            publicHeadersPath: "."
        ),
        .target(
            name: "DIOTradPlusAdapter",
            dependencies: [
                .product(
                    name: "TradPlusAdSDK",
                    package: "TradPlusAdSDK-SPM"
                ),
                .product(
                    name: "DIOSDK",
                    package: "DIOSDK"
                )
            ],
            path: "TradPlus",
            publicHeadersPath: "."
        ),
        .target(
            name: "DIOTradPlusAdapterNoFAN",
            dependencies: [
                .product(
                    name: "TradPlusAdSDK",
                    package: "TradPlusAdSDK-SPM"
                ),
                .product(
                    name: "DIOSDK-WithoutFBAudienceNetwork",
                    package: "DIOSDK"
                )
            ],
            path: "TradPlus-NOFAN",
            publicHeadersPath: "."
        )
    ]
)
