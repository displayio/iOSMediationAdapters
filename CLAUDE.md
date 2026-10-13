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

### FBAudienceNetwork (Meta) variants

- CocoaPods: every podspec depends on `DIOSDK`, whose default subspec `Full` brings FBAudienceNetwork.
  There is no CocoaPods variant without Meta.
- SPM: only GAM has a variant without Meta — product `GAM-DIO-Adapter-WithoutFBAudienceNetwork`,
  target `DIOGAMAdapterNoFAN`, built from `GAM-NOFAN/` against `DIOSDK-WithoutFBAudienceNetwork`.
  No other adapter needs one; do not add them unless asked.
- **The GAM variant without Meta must keep working** — publishers depend on it.
- `GAM-NOFAN/` is a byte-for-byte copy of `GAM/`. It exists because SPM rejects two targets sharing
  one source folder ("overlapping sources", fixed in 4.5.5) — do not point both targets at `GAM/`.
- Check on every release: `diff -rq GAM GAM-NOFAN` is empty, and the build log of the
  `GAM-DIO-Adapter-WithoutFBAudienceNetwork` scheme contains no `FBAudienceNetwork-product` target.

## Release flow

1. Copy the adapter sources from the development repo into its folder and into `GAM-NOFAN/` for GAM;
   `diff -rq <folder> <dev folder>` must be empty, and so must `diff -rq GAM GAM-NOFAN`.
2. Bump every podspec `s.version` and `DIOSDK >= …` to the DIO SDK version; bump the `DIOSDK`
   minimum in `Package.swift`; update `README.md`, `CHANGELOG.md`, `HANDOFF.md`.
3. Validate: `pod lib lint <podspec> --allow-warnings --skip-tests` (full, with compilation) for each
   podspec; `xcodebuild -scheme <SPM product> -destination 'generic/platform=iOS Simulator' build`
   for each SPM product; the Meta check above.
4. Commit, push, tag the exact version (`4.8.1`, no prefix) and push the tag — SPM releases from the
   tag.
5. Only after the tag is on GitHub: `pod trunk push <podspec> --allow-warnings` for each podspec
   (trunk fetches the sources by the tag). Trunk versions cannot be overwritten — a mistake means a
   new version.

## Versions & docs (rules)

- All adapters share one version, three-part, **always equal to the DIO SDK version** (e.g. `4.8.1`).
  The adapters report `[DIOController sharedInstance] getSDKVersion` as their own version.
- DIOSDK 4.8.x requires iOS 15.0 — every podspec and `Package.swift` use iOS 15.0.
- On **every** update update [`CHANGELOG.md`](./CHANGELOG.md), [`HANDOFF.md`](./HANDOFF.md) and this
  `CLAUDE.md` in the same change.
- Commits: Conventional Commits; **do not add a Co-Authored-By trailer and do not mention Claude
  in commit messages.**
