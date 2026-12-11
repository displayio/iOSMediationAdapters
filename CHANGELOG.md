# Changelog

## 4.8.4

All adapters now require **DIOSDK 4.8.4** and are distributed through **Swift Package Manager only**.

- **Every adapter has a variant without Meta Audience Network**: `<Adapter>-DIO-Adapter-WithoutFBAudienceNetwork`, built against `DIOSDK-WithoutFBAudienceNetwork` (until now only GAM had one).
- **TopOn is available through SPM** (`TopOn-DIO-Adapter`), using TopOn's own packages `TPNiOS_SPM` and `TPNMediationAdxSmartdigimktAdapter_SPM`.
- **CocoaPods dropped**: the podspecs are removed (CocoaPods Trunk is read-only since 2 December 2026).
- **Placement type checks** in every adapter: a placement of the wrong type fails the load with a clear message instead of reporting a loaded ad that cannot show. Banner-type adapters accept banner, infeed, interscroller and inline placements (TradPlus and TopOn also interswipe); interstitial and rewarded adapters accept interstitial placements; the TradPlus native adapter accepts native placements.
- **Medium Rectangle removed**: a 300x250 slot uses an infeed placement.
- **Interstitial**: DIOSDK reports completion for display interstitials when the close button countdown ends; completion never closes the ad, only the close button does.
- **Rewarded**: the reward is granted on completion for display creatives too.
- **Interswipe**: full-screen size in the TradPlus and TopOn banner adapters.
- **IronSource**: the adapter version is now the DIOSDK version (it was a hard-coded constant).
- Tested with Google Mobile Ads 13.13.0, AppLovinSDK 13.7.1, LevelPlay 9.8.0, TPNiOS 6.5.94, TradPlusAdSDK 15.20.0.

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
