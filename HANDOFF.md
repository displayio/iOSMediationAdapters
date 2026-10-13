# Handoff — iOS mediation adapters 4.8.1

Status as of 2026-10-13. Release **prepared and committed, not released**: no tag, no
`pod trunk push`.

## State

- All five adapter folders are identical to their development repos (`diff -rq` empty, `GAM-NOFAN`
  included).
- All podspecs: `4.8.1`, `DIOSDK >= 4.8.1`, iOS 15.0. `Package.swift`: `DIOSDK` from `4.8.1`.
- `README.md` requirements updated.
- Checks passed:
  - full `pod lib lint --allow-warnings --skip-tests` (with compilation) for all five podspecs —
    warnings only (deprecated `MEDIUMRECTANGLE` / rewarded placement, default Swift version);
  - every SPM product builds for the simulator (resolved DIOSDK 4.8.1, TradPlusAdSDK 15.16.0);
  - GAM without Meta: `GAM` and `GAM-NOFAN` identical; the
    `GAM-DIO-Adapter-WithoutFBAudienceNetwork` build graph has no FBAudienceNetwork target.
- Runtime results per adapter are in each development repo's `HANDOFF.md`.

## Xcode 27 and CocoaPods validation

Full lint (and therefore `pod trunk push`, which runs it) fails under Xcode 27: the network pods
(Google-Mobile-Ads-SDK, UMP, AppLovinSDK, IronSourceSDK, TPN, TradPlus) declare iOS 12.0, which
Xcode 27 no longer builds. Not a problem in our specs. Workaround, local only — the specs are not
changed:

```bash
printf 'IPHONEOS_DEPLOYMENT_TARGET = 15.0\n' > /tmp/ios15.xcconfig
export XCODE_XCCONFIG_FILE=/tmp/ios15.xcconfig
```

With it all five podspecs pass. Use the same environment for `pod trunk push`.

## Release steps (when instructed)

1. `git push`, then `git tag 4.8.1` and `git push origin 4.8.1` — SPM releases from the tag.
2. Only after the tag is on GitHub, with `XCODE_XCCONFIG_FILE` set:
   `pod trunk push <name>-DIO-Adapter.podspec --allow-warnings` for GAM, AppLovin, IronSource,
   TopOn, TradPlus (trunk session valid until 2027-02-18). Trunk versions cannot be overwritten.
3. Update the publisher docs (`~/Desktop/Docs/wp-documentation`, iOS adapters page) to 4.8.1.

## Open problems

- AppLovin MAX adapter was not run against live MAX traffic: the test SDK key is rejected.
- TopOn rewarded: DIOSDK does not emit `OnAdStarted` for interstitial video, so TopOn never gets
  "video start" (SDK behaviour, see `TopOnIOS/HANDOFF.md`).
