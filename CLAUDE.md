# CLAUDE.md

Guidance for working in this repository.

> ## ⛔ NEVER MAKE CHANGES WITHOUT APPROVAL
> Show the plan / diff first and wait for an explicit OK. Read-only investigation is fine.

## What this repo is

The **published** iOS mediation adapters for the display.io SDK (`DIOSDK`), distributed through
Swift Package Manager only (`Package.swift`). Remote: `displayio/iOSMediationAdapters`. Nothing is
developed here — each folder is a copy of the adapter from its development repo, which has the test
app (with a scheme for each variant, with and without Meta):

| Folders | SPM products | Source of truth |
|---|---|---|
| `GAM/`, `GAM-NOFAN/` | `GAM-DIO-Adapter`, `GAM-DIO-Adapter-WithoutFBAudienceNetwork` | `~/Desktop/iOSWork/GAMAdaptorIOS/DIOAdapterGoogleAds` |
| `AppLovin/`, `AppLovin-NOFAN/` | `AppLovin-DIO-Adapter`, `AppLovin-DIO-Adapter-WithoutFBAudienceNetwork` | `~/Desktop/iOSWork/AppLovin_iOS/DIOAdapterAppLovin` |
| `IronSource/`, `IronSource-NOFAN/` | `IronSource-DIO-Adapter`, `IronSource-DIO-Adapter-WithoutFBAudienceNetwork` | `~/Desktop/iOSWork/IronSource_iOS/DDIOAdapterIronSource` |
| `TopOn/`, `TopOn-NOFAN/` | `TopOn-DIO-Adapter`, `TopOn-DIO-Adapter-WithoutFBAudienceNetwork` | `~/Desktop/iOSWork/TopOnIOS/TopOnAdapter` |
| `TradPlus/`, `TradPlus-NOFAN/` | `TradPlus-DIO-Adapter`, `TradPlus-DIO-Adapter-WithoutFBAudienceNetwork` | `~/Desktop/iOSWork/TradPlusIOS/TradPlusAdapter` |

### FBAudienceNetwork (Meta) variants

- Every adapter has two products. The default one depends on `DIOSDK` (brings FBAudienceNetwork),
  the `-WithoutFBAudienceNetwork` one (target `DIO<Name>AdapterNoFAN`) on
  `DIOSDK-WithoutFBAudienceNetwork`.
- **The variants without Meta must keep working** — publishers depend on them.
- `<Name>-NOFAN/` is a byte-for-byte copy of `<Name>/`. It exists because SPM rejects two targets
  sharing one source folder ("overlapping sources") — never point both targets at one folder.
- TopOn comes from TopOn's own SPM packages (`github.com/topon-packages/TPNiOS_SPM` and
  `TPNMediationAdxSmartdigimktAdapter_SPM`); their binaries are on Alibaba's global CDN and download
  outside China.

## Release flow

1. Copy the adapter sources from the development repo into `<Name>/` and `<Name>-NOFAN/`;
   `diff -rq <Name> <dev folder>` and `diff -rq <Name> <Name>-NOFAN` must be empty.
2. Bump the `DIOSDK` minimum in `Package.swift` to the DIO SDK version; update `README.md`,
   `CHANGELOG.md`, `HANDOFF.md`.
3. Validate: `swift package update`, then
   `xcodebuild -scheme <product> -destination 'generic/platform=iOS' build` for all ten products.
   Meta check: the build log of every `-WithoutFBAudienceNetwork` scheme has no
   `Target 'FBAudienceNetwork…` / `target 'FBAudienceNetwork…` line.
4. Commit, push, tag the exact version (`4.8.4`, no prefix) and push the tag — SPM releases from the
   tag.

CocoaPods is gone: Trunk became read-only on 2 December 2026. Do not add podspecs back.

## Versions & docs (rules)

- All adapters share one version, three-part, **always equal to the DIO SDK version** (e.g. `4.8.4`).
  Every adapter reports `[DIOController sharedInstance] getSDKVersion` as its own version.
- DIOSDK 4.8.x requires iOS 15.0 — `Package.swift` uses iOS 15.0.
- On **every** update update [`CHANGELOG.md`](./CHANGELOG.md), [`HANDOFF.md`](./HANDOFF.md) and this
  `CLAUDE.md` in the same change.
- Commits: Conventional Commits; **do not add a Co-Authored-By trailer and do not mention Claude
  in commit messages.**
