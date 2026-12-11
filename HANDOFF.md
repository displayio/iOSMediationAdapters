# Handoff — iOS mediation adapters 4.8.4

Status as of 2026-12-11. **Released 4.8.4** through SPM (tag `4.8.4`). CocoaPods is dropped; the
last CocoaPods release is 4.8.1.

## State

- All five adapter folders and their `-NOFAN` copies are identical to the development repos
  (`diff -rq` empty).
- `Package.swift`: ten products (each adapter with and without Meta), `DIOSDK` from `4.8.4`,
  TopOn through `TPNiOS_SPM` 6.5.94 and `TPNMediationAdxSmartdigimktAdapter_SPM` 60587.2.10,
  TradPlus from 15.20.0.
- Checks passed: all ten products build for iOS (resolved DIOSDK 4.8.4, Google Mobile Ads 13.13.0,
  AppLovinSDK 13.7.1, LevelPlay 9.8.0, TPNiOS 6.5.94, TradPlusAdSDK 15.20.0); no FBAudienceNetwork
  target in the build graph of any `-WithoutFBAudienceNetwork` product.
- Runtime: every adapter was tested on an iPhone 17 Pro in both variants from its development repo.

## Next steps

- Update the publisher docs (`~/Desktop/Docs/wp-documentation`, iOS adapters page) to 4.8.4: SPM only,
  variants without Meta, TopOn through SPM.

## Open problems

- AppLovin MAX adapter was not run against live MAX traffic: the test SDK key is rejected.
