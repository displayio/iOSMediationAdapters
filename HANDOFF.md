# Handoff — iOS mediation adapters 4.8.1

Status as of 2026-10-13. Release **prepared and committed, not released**: no tag, no
`pod trunk push`.

## State

- All five adapter folders are identical to their development repos (`diff -rq` empty, `GAM-NOFAN`
  included).
- All podspecs: `4.8.1`, `DIOSDK >= 4.8.1`, iOS 15.0. `Package.swift`: `DIOSDK` from `4.8.1`.
- `README.md` requirements updated.
- Checks passed: `pod lib lint --quick` for all five podspecs; every SPM product builds for the
  simulator (resolved DIOSDK 4.8.1, TradPlusAdSDK 15.16.0).
- Runtime results per adapter are in each development repo's `HANDOFF.md`.

## Release steps (when instructed)

1. `git tag 4.8.1` and `git push --follow-tags`.
2. `pod trunk push` for `GAM-DIO-Adapter`, `AppLovin-DIO-Adapter`, `IronSource-DIO-Adapter`,
   `TopOn-DIO-Adapter`, `TradPlus-DIO-Adapter`.
3. Update the publisher docs (`~/Desktop/Docs/wp-documentation`, iOS adapters page) to 4.8.1.

## Open problems

- AppLovin MAX adapter was not run against live MAX traffic: the test SDK key is rejected.
- TopOn rewarded: DIOSDK does not emit `OnAdStarted` for interstitial video, so TopOn never gets
  "video start" (SDK behaviour, see `TopOnIOS/HANDOFF.md`).
