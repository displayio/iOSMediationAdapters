# CLAUDE.md

Guidance for working in this repository.

> ## ⛔ NEVER MAKE CHANGES WITHOUT APPROVAL
> Show the plan / diff first and wait for an explicit OK. Read-only investigation is fine.

## What this repo is

The **published** iOS mediation adapters for the display.io SDK (`DIOSDK`), distributed through
CocoaPods (one podspec per adapter) and Swift Package Manager (`Package.swift`). Remote:
`displayio/iOSMediationAdapters`. Nothing is developed here — each folder is a copy of the adapter
from its development repo, which has the test app:

| Folder | Pod / SPM product | Source of truth |
|---|---|---|
| `GAM/`, `GAM-NOFAN/` | `GAM-DIO-Adapter`, SPM also `GAM-DIO-Adapter-WithoutFBAudienceNetwork` | `~/Desktop/iOSWork/GAMAdaptorIOS/DIOAdapterGoogleAds` |
| `AppLovin/` | `AppLovin-DIO-Adapter` | `~/Desktop/iOSWork/AppLovin_iOS/DIOAdapterAppLovin` |
| `IronSource/` | `IronSource-DIO-Adapter` | `~/Desktop/iOSWork/IronSource_iOS/DDIOAdapterIronSource` |
| `TopOn/` | `TopOn-DIO-Adapter` (CocoaPods only — TPN has no Swift package) | `~/Desktop/iOSWork/TopOnIOS/TopOnAdapter` |
| `TradPlus/` | `TradPlus-DIO-Adapter` | `~/Desktop/iOSWork/TradPlusIOS/TradPlusAdapter` |

`GAM-NOFAN/` is identical to `GAM/`; only the SPM target links `DIOSDK-WithoutFBAudienceNetwork`.

## Release flow

1. Copy the adapter sources from the development repo; `diff -rq <folder> <dev folder>` must be empty
   (`GAM-NOFAN` too).
2. Bump every podspec `s.version` and `DIOSDK >= …` to the DIO SDK version; bump the `DIOSDK`
   minimum in `Package.swift`; update `README.md`, `CHANGELOG.md`, `HANDOFF.md`.
3. Validate: `pod lib lint <podspec> --quick` for each podspec, and
   `xcodebuild -scheme <SPM product> -destination 'generic/platform=iOS Simulator' build` for each
   SPM product.
4. Commit, tag the exact version (`4.8.1`, no prefix), push with tags, `pod trunk push` each podspec.
   SPM picks the release up from the tag.

## Versions & docs (rules)

- All adapters share one version, three-part, **always equal to the DIO SDK version** (e.g. `4.8.1`).
  The adapters report `[DIOController sharedInstance] getSDKVersion` as their own version.
- DIOSDK 4.8.x requires iOS 15.0 — every podspec and `Package.swift` use iOS 15.0.
- On **every** update update [`CHANGELOG.md`](./CHANGELOG.md), [`HANDOFF.md`](./HANDOFF.md) and this
  `CLAUDE.md` in the same change.
- Commits: Conventional Commits; **do not add a Co-Authored-By trailer and do not mention Claude
  in commit messages.**
