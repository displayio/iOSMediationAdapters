# Changelog

## 4.8.1

All adapters now require **DIOSDK 4.8.1** and **iOS 15.0** (CocoaPods and SPM).

- **IronSource (LevelPlay)**
  - New rewarded video adapter (`ISDIOCustomRewardedVideo`).
  - Interstitial: `closed` is reported only when the user closes the ad, no longer as soon as the
    video ends; a show failure before display is now reported.
  - Banner: a placement that does not match the requested size fails the load; `loaded` arrives
    before `displayed`; a banner destroyed while loading is no longer delivered.
  - Instances no longer share one ad object.
  - Full list: `IronSource_iOS/CHANGELOG.md`. Tested with IronSourceSDK 9.6.1.0.
- **TopOn**: the adapter version reported to TopOn is the DIO SDK version (was a hard-coded `1.0.0`).
  Tested with TPNiOS 6.5.90 and TPNMediationAdxSmartdigimktAdapter 6.5.79.2.1.
- **GAM**: no code changes. Tested with Google-Mobile-Ads-SDK 13.11.0.
- **AppLovin MAX**: no code changes. Builds against AppLovinSDK 13.6.4.
- **TradPlus**: no code changes. Tested with TradPlusAdSDK 15.16.0.

## 4.8.0

- New TradPlus adapter.

## 4.7.1

- DIOSDK 4.7.1.

## 4.5.5

- Fixed overlapping sources in the SPM package.
