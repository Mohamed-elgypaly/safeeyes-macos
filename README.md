# SafeEyes for macOS

A native macOS sister port of [SafeEyes](https://github.com/slgobinath/safeeyes) designed to prevent digital eye strain and Repetitive Strain Injury (RSI). Written in Swift, SwiftUI, AppKit, and Combine with zero third-party dependencies — no Python runtime and no GTK required.

---

## Screenshots

### Short Break Overlay
![SafeEyes Short Break Overlay](docs/screenshots/break-overlay.png)

### Long Break (Strict Mode)
![SafeEyes Strict Mode Overlay](docs/screenshots/strict-mode-overlay.png)

### Native Settings (English & Arabic RTL)

| Settings — Breaks (English) | Settings — Breaks (Arabic RTL) |
| :---: | :---: |
| ![SafeEyes Settings English](docs/screenshots/settings-breaks.png) | ![SafeEyes Settings Arabic RTL](docs/screenshots/settings-arabic-rtl.png) |

---

## Features

- **Menu Bar App (`LSUIElement`) + Direct Settings Access:** Lives quietly in the macOS menu bar with a live countdown timer (no Dock clutter). If your menu bar is crowded or hidden behind a MacBook notch, re-launching **SafeEyes** from Spotlight/Applications — or running `open -a SafeEyes --args --settings` — opens **SafeEyes Settings** directly.
- **Explicit `Cancel / Apply / OK` Settings Session Controls:** Preview edits immediately with full session snapshot rollback via **Cancel** or explicit commit via **Apply / OK**.
- **Short & Long Breaks:** Configurable short breaks (e.g., 20-20-20 rule) and periodic long breaks with built-in eye and stretching exercise prompts.
- **Multi-Monitor Fullscreen Overlays:** Shields all connected displays across native fullscreen Spaces, and automatically rebuilds overlays when monitors are plugged in, unplugged, or resized.
- **Smart Idle & System Awareness:** Detects inactivity via `CGEventSource` (no Accessibility permission required) and pauses/credits breaks across system sleep, display sleep, and screen lock/unlock.
- **Strict Mode with Emergency Exit:** Locks app-switching shortcuts and hides the Dock/menu bar during breaks. Holding `⌥⌘⇧E` (Option + Command + Shift + E) for 5 seconds force-skips a break in an emergency.
- **Localization & Accessibility:** Native English and Arabic localization (`Localizable.xcstrings`) with full RTL layout support, VoiceOver labels/hints, and Reduce Motion support.
- **Launch at Login:** Uses macOS `SMAppService` with approval status detection.
- **Deterministic Core:** Break scheduling is driven by a pure reducer (`BreakScheduler.reduce`) covered by 32 automated unit and integration tests.

---

## Download (`v1.0.0` DMG)

1. Download **`SafeEyes.dmg`** from [GitHub Releases](https://github.com/Mohamed-elgypaly/safeeyes-macos/releases/latest).
2. Drag **`SafeEyes.app`** into `/Applications`.
3. Because open-source builds are distributed without a paid Apple Developer ID certificate, clear Gatekeeper quarantine once before first launch:
   ```bash
   xattr -cr /Applications/SafeEyes.app
   open /Applications/SafeEyes.app
   ```

---

## System Requirements

- **OS:** macOS 13.0 (Ventura) or newer
- **Architecture:** Apple Silicon (`arm64`) and Intel (`x86_64`)
- **Build Tools:** Xcode 15+ and [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`)

---

## Building and Running from Source

### 1. Generate the Xcode Project
```bash
xcodegen generate
```

### 2. Build via Command Line
```bash
xcodebuild build \
  -project SafeEyes.xcodeproj \
  -scheme SafeEyes \
  -destination 'platform=macOS' \
  CODE_SIGNING_ALLOWED=NO
```

### 3. Run the Test Suite
```bash
xcodebuild test \
  -project SafeEyes.xcodeproj \
  -scheme SafeEyes \
  -destination 'platform=macOS' \
  CODE_SIGNING_ALLOWED=NO
```

### 4. Open in Xcode
```bash
open SafeEyes.xcodeproj
```

> **Unsigned / Open-Source Builds & Gatekeeper:** You do not need a paid Apple Developer account to build or run SafeEyes locally. If you share an unsigned build, macOS Gatekeeper can be bypassed on first launch via right-click → **Open**, or by running `xattr -cr SafeEyes.app`.

---

## Strict Mode & Emergency Exit

When **Strict Mode** is enabled:
- Break overlays cover all displays and hide the Dock and menu bar.
- App-switching shortcuts (`⌘Tab`, `⌘Q`, `⌘H`, `Esc`) are blocked while a break is active.
- Regular skip and postpone actions are disabled.

**Emergency Exit:** Hold `⌥⌘⇧E` (**Option + Command + Shift + E**) continuously for **5 seconds** to safely dismiss the overlay and resume your desktop.

---

## Permissions & Privacy

- **No Accessibility permission required:** Idle detection uses `CGEventSource.secondsSinceLastEventType`.
- **No Input Monitoring permission required:** Keystrokes are never logged or recorded.
- **Notifications (optional):** Requested on first launch to show pre-break alerts.

---

## Packaging a Release

To build a release archive and DMG (signing and notarization are optional — omit the environment variables for an unsigned local DMG):

```bash
export DEVELOPER_ID_APPLICATION="Developer ID Application: Your Name (TEAMID)"
export NOTARY_APPLE_ID="your-apple-id@example.com"
export NOTARY_PASSWORD="app-specific-password"
export NOTARY_TEAM_ID="TEAMID"

./scripts/release.sh
```

---

## License

SafeEyes for macOS is free software licensed under the [GNU General Public License v3.0](LICENSE).

---

## Acknowledgments

SafeEyes for macOS is a sister macOS port inspired by the original cross-platform [SafeEyes](https://github.com/slgobinath/safeeyes) project by Gobinath Loganathan and contributors. For Linux support, please visit the upstream [slgobinath/safeeyes](https://github.com/slgobinath/safeeyes) repository.
