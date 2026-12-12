# CC26 Liquid Glass — iOS 12 Theos project

This project combines the CC26 layout/media tweak with the supplied ControlCenter.x hooks,
LGGlassKit/LGLiveBackdropView support, shared preferences support, host registry, and the
LGGlass.m renderer bridge.

## Target

- Deployment target: iOS 12.0
- Architectures: arm64 and arm64e
- Process: SpringBoard
- Build with Theos on macOS/Linux with an iOS SDK installed.

## Build

```sh
make clean
make package
```

The resulting Debian package is written under `.theos/packages/`.

## iOS 12 compatibility changes

- Replaced iOS 13 SF Symbols and `UIImageSymbolConfiguration` usage in CC26's top controls
  with iOS 12-safe text glyph buttons.
- Replaced `UIAction`, `UIMenu`, `UIButton` menu APIs and primary-action events with
  classic target/action handling. The power control invokes `sbreload` directly.
- Removed compile-time dependencies on `CALayer.cornerCurve` and newer continuous-corner
  constants; corner behavior is applied through runtime selector checks and falls back to
  ordinary `cornerRadius` on iOS 12.
- Added a legacy Control Center controller hook and generic view-tree styling for the
  pre-iOS-13 Control Center hierarchy.
- Updated package firmware bounds to iOS 12.x and the Theos deployment target to 12.0.

## Renderer notes

`LGGlass.m` is included as the supplied renderer bridge. Its low-cost backdrop implementation
uses private Core Animation backdrop/filter APIs when present. Its optional Metal path loads
`LGKCore.dylib` from `/Library/PreferenceBundles/26ExtrasPrefs.bundle/LGK/`; that binary and
its Metal resources were not among the uploaded files, so the tweak safely falls back to the
backdrop renderer unless that separately installed renderer bundle is present.

The original Liquid Glass host implementation is also included through `LGGlassKit.x`,
`LGLiveBackdropView.m`, `LGSharedSupport.m`, and the supplied host/state headers. Some of its
newer private Control Center class hooks will naturally be inactive on iOS 12; the legacy
controller hook handles the older hierarchy.

## Important

This is a source port, not a claim of a verified device build. Theos and an iOS 12 device
were not available in this environment, so compile/runtime validation must still be done
with Theos and on-device. Private class names and private Core Animation filter behavior
vary across iOS 12 point releases. If a specific iOS 12 device fails to load a hook, collect
the SpringBoard crash log and the exact iOS 12.x version for a targeted fix.
