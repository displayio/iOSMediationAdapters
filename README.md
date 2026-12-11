# iOSMediationAdapters

Mediation adapters for the [display.io](https://www.display.io/) SDK.
Lets you serve DIOSDK ads through third-party mediation platforms.

---

## 📦 Available adapters

Every adapter comes in two Swift Package Manager products: with Meta Audience Network (`FBAudienceNetwork`) and without it.

| Adapter | SPM product | Without FBAudienceNetwork | Network SDK |
|---|---|---|---|
| Google Ad Manager | `GAM-DIO-Adapter` | `GAM-DIO-Adapter-WithoutFBAudienceNetwork` | Google Mobile Ads 12.x–13.x |
| AppLovin MAX | `AppLovin-DIO-Adapter` | `AppLovin-DIO-Adapter-WithoutFBAudienceNetwork` | AppLovinSDK 12.x–13.x |
| IronSource (LevelPlay) | `IronSource-DIO-Adapter` | `IronSource-DIO-Adapter-WithoutFBAudienceNetwork` | LevelPlay (`UnityMediationSDK`) >= 9.0 |
| TopOn | `TopOn-DIO-Adapter` | `TopOn-DIO-Adapter-WithoutFBAudienceNetwork` | `TPNiOS` >= 6.5.94, `TPNMediationAdxSmartdigimktAdapter` >= 60587.2.10 |
| TradPlus | `TradPlus-DIO-Adapter` | `TradPlus-DIO-Adapter-WithoutFBAudienceNetwork` | `TradPlusAdSDK` >= 15.20.0 |

All adapters require **`DIOSDK` >= 4.8.4** and iOS 15.0+. The adapter version always equals the DIOSDK version.

### Without FBAudienceNetwork (Meta)

The default products pull in `DIOSDK` together with `FBAudienceNetwork`. The `…-WithoutFBAudienceNetwork` products depend on `DIOSDK-WithoutFBAudienceNetwork` instead; if the app still wants Meta demand, it adds `FBAudienceNetwork` itself, in any version. Add one variant per adapter, never both.

---

## 🚀 Installation (Swift Package Manager)

1. In Xcode: **File > Add Packages...**
2. Enter URL:

   ```
   https://github.com/displayio/iOSMediationAdapters
   ```

3. Pick version `4.8.4` (Up to Next Major).
4. Select the products you need, one variant per adapter.
5. Add `-ObjC` to **Build Settings → Other Linker Flags**: the mediation SDKs create the adapters by class name, and without `-ObjC` the linker strips them.

`DIOSDK` and the network SDK are pulled in automatically.

> CocoaPods is no longer supported: CocoaPods Trunk became read-only on 2 December 2026, and DIOSDK is distributed through SPM only. The last CocoaPods release of the adapters is 4.8.1.

---

## 📋 Requirements

- iOS 15.0+
- Swift 5.9 or higher
- Xcode 15+

---

## 🧑‍💻 Maintainers

📧 billing@display.io

---

## 📄 License

See [LICENSE](LICENSE)
