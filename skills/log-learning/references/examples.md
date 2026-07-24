# Worked Examples

One entry per `type`. The `bug` example lives in `SKILL.md`; these cover the other
three. Read these for calibration on **how much detail is enough** — not as templates
to fill in mechanically.

Note in all of them: the summary paragraph answers the question before any narrative
starts, failed approaches are named with their reasons, and paths are repo-relative.

---

## `type: gotcha`

A trap that will bite again. The value is the negative knowledge — the obvious
approach is the wrong one, and nothing about the failure says so.

````markdown
---
title: Loose audio files are silently dropped from generated watchOS target bundles
date: 2026-07-11
type: gotcha
domains: [watchos, expo]
tags: [xcassets, avfoundation, apple-targets, resources]
project: meditation-app
status: resolved
symptom: "Bundle.main.url(forResource:) returns nil for an mp3 that is clearly in the watch target folder"
dead_ends:
  - "copying media files into the watch target directory and expecting them to be bundled"
  - "playing through an .ambient audio session"
---

# Loose audio files are silently dropped from generated watchOS target bundles

Custom sounds placed as loose files in the watch target never reached the app bundle,
so `Bundle.main.url(forResource:)` returned `nil` at runtime with no build-time
warning. Target-generating plugins only recognise `.swift`, `.plist`, `.xcassets` and
`.entitlements`, and drop everything else. Fix: ship binary media as **data assets**
inside `Assets.xcassets` and load them with `NSDataAsset`.

## What it looked like

No build error, no warning. Purely a runtime `nil`:

```swift
Bundle.main.url(forResource: "bell", withExtension: "mp3")  // nil
```

## What we tried

- **Copying the files into the watch target directory** — they never made it into the
  "Copy Bundle Resources" build phase, because the generated project does not add
  unrecognised file types to it.
- **Playing through an `.ambient` audio session** — a separate problem found along the
  way: on watchOS, `.ambient` does not reliably route to the built-in speaker when no
  Bluetooth headphones are connected.

## Root cause

The watch Xcode target is generated at prebuild time by an Apple-targets plugin. Its
file-type allowlist excludes media, and exclusion is silent — the file simply is not
referenced by the generated project.

## Fix

Package the audio as a dataset in the target's asset catalog, which compiles into
`Assets.car` and is always bundled:

```
targets/watch/Assets.xcassets/bell.dataset/
  bell.mp3
  Contents.json      # { "data": [{ "idiom": "universal", "filename": "bell.mp3" }] }
```

Load the bytes directly rather than resolving a bundle URL:

```swift
guard let asset = NSDataAsset(name: "bell") else { return }
try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
try AVAudioSession.sharedInstance().setActive(true)
audioPlayer = try AVAudioPlayer(data: asset.data)
audioPlayer?.play()
```

## Rule going forward

In any generated (non-hand-maintained) Apple target, never rely on loose resource
files. Asset catalog or it is not in the bundle. Use `.playback` on watchOS so audio
routes to the watch speaker.
````

---

## `type: learning`

No bug — just how something actually works, learned the slow way. Free-form after the
summary; no fixed section shape.

````markdown
---
title: Expo local native modules need pod packaging, not just Swift source
date: 2026-07-10
type: learning
domains: [ios, expo, native-modules]
tags: [autolinking, cocoapods, podspec]
project: meditation-app
status: resolved
symptom: "Cannot find native module 'X' at runtime despite the Swift file existing under modules/"
---

# Expo local native modules need pod packaging, not just Swift source

A local module under `modules/` is not discovered by autolinking on the strength of
its Swift source alone. It needs `package.json`, `expo-module.config.json` **and** an
iOS `.podspec` before the native class is registered — without them, JS resolves the
import fine and fails at `requireNativeModule` with a runtime error that looks like a
JS problem.

## What autolinking actually needs

| File                                | Why                                         |
| ----------------------------------- | ------------------------------------------- |
| `package.json`                      | makes the directory a resolvable package     |
| `expo-module.config.json`           | declares the module to Expo autolinking      |
| `ios/<Name>.podspec`                | makes CocoaPods build and link the native code |

Missing any one produces the same symptom, which is why this is easy to misdiagnose as
a JS import problem.

## Checking it worked

```sh
npx expo-modules-autolinking resolve --platform ios
```

The module, its pod name, and its module class should all appear. Then re-run
`pod install --project-directory=ios`.

## Swift 6 note

The module class needs to be `final` and `@unchecked Sendable` for Swift 6 to accept
callback captures across the bridge.
````

---

## `type: decision`

Different body shape: Context / Options considered / Decision / Consequences. Log the
options that were rejected — that is what stops the decision being relitigated later.

````markdown
---
title: Pin iOS deployment target to 17.0 rather than the current SDK version
date: 2026-07-09
type: decision
domains: [ios, build]
tags: [deployment-target, cocoapods]
project: meditation-app
status: resolved
symptom: "CocoaPods could not find compatible versions for pod requiring a higher minimum deployment target"
---

# Pin iOS deployment target to 17.0 rather than the current SDK version

A dependency required iOS 17 / watchOS 11 minimums and the generated Expo app defaulted
lower, breaking `pod install`. Raised `expo.ios.deploymentTarget` to `17.0` and the
watch target to `11.0` — deliberately *not* to the Xcode-era number, which would drop
supported devices for no benefit.

## Context

`pod install` failed: the dependency's podspec declares iOS 17.0 / watchOS 11.0
minimums, above what the generated project was requesting.

## Options considered

- **Raise to 17.0 / 11.0** — the actual minimum the dependency requires.
- **Raise to the current SDK-era number (26)** — makes the error go away, but confuses
  an SDK version with a minimum supported OS and cuts off every device below it.
- **Drop or vendor the dependency** — disproportionate; the version constraint is
  reasonable.

## Decision

Set the minimums to exactly what is required, in the durable source config rather than
in generated output:

- `app.json` → `expo.ios.deploymentTarget = "17.0"`
- `targets/watch/expo-target.config.js` → `deploymentTarget = "11.0"`

## Consequences

- Devices below iOS 17 / watchOS 11 are unsupported. Acceptable for this app.
- Anything set in generated `ios/` is lost on the next prebuild — deployment targets
  must always be changed in the source config.
- Raising these again should be driven by a dependency requirement, never by whatever
  Xcode happens to default to.
````
