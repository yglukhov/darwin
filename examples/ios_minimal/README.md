# Nim UIKit Todo Demo

A storyboard-free iOS Todo/Settings app built with `darwin/ui_kit` and `darwin/objc/runtime` — structured like a typical native iOS app rather than a flat widget gallery.

## App structure

- **Root**: `UITabBarController` with two tabs (`Todos` and `Settings`), each backed by its own `UINavigationController` with SF Symbols tab icons (`list.bullet`, `gearshape`).
- **Todo tab**:
  - Large title navigation bar (`prefersLargeTitles`), `+` (Add) and `Edit` bar button items (`UIBarButtonItem`).
  - Grouped `UITableView` (`InsetGrouped`) with `未完成` / `已完成` section headers, SF Symbol status icons and a pending-count tab badge.
  - Tap `+` to present a `UIAlertController` with an embedded `UITextField` (`addTextFieldWithConfigurationHandler:`) to add a todo.
  - Swipe a row to delete (`tableView:commitEditingStyle:forRowAtIndexPath:` with animated row deletion).
  - Tap a row for an ActionSheet (mark done/undone or share via `UIActivityViewController`).
  - Pull to refresh (`UIRefreshControl`), and drag scroll to dismiss keyboard.
  - Todos are persisted as JSON via `std/json` into `NSUserDefaults`, so data survives relaunch.
- **Settings tab**:
  - Dark/Light appearance switch (`overrideUserInterfaceStyle` on the tab controller).
  - `UIButtonConfiguration` buttons (tinted with icon, filled blue with icon) for `UIPasteboard` copy and `UIActivityViewController` sharing.
  - A keyboard test `UITextField` (`UIReturnKeyDone` + `textFieldShouldReturn:` delegate resigning first responder).
  - A `UIVisualEffectView` frosted-glass card over a colored background.

## Run locally on macOS via Mac Catalyst (no full Xcode required)

On an Apple Silicon Mac with Command Line Tools (whose SDK includes `System/iOSSupport`):

```bash
./run_catalyst.sh
```

Builds `build/catalyst/UIKitMinimal.app`, ad-hoc codesigns it and opens it in the foreground (window sized 414x896 on the main display). To reset persisted demo todos:

```bash
defaults delete org.nim.uikit.minimal demo_todos_v1
```

## Build and run on an iOS Simulator (requires full Xcode)

```bash
xcode-select -p   # must point to Xcode.app/Contents/Developer
./build_ios_sim.sh arm64

xcrun simctl list devices available
xcrun simctl boot <device> || true
xcrun simctl install booted build/ios-sim/UIKitMinimal.app
xcrun simctl launch booted org.nim.uikit.minimal
```

Note: iOS 13+ (and macOS Catalyst) requires scene-based lifecycle (`UIApplicationSceneManifest` in `Info.plist`), which is already configured for `DemoSceneDelegate`. All ObjC classes (`DemoActions`, `DemoSceneDelegate`, `DemoAppDelegate`) are registered at runtime via `allocateClassPair` / `addMethod` / `addProtocol` before calling `UIApplicationMain`.
