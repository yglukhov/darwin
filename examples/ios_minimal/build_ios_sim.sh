#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$DIR/../.." && pwd)"

SDK_PATH="$(xcrun --sdk iphonesimulator --show-sdk-path 2>/dev/null || true)"
if [[ -z "$SDK_PATH" ]]; then
  echo "error: iphonesimulator SDK not found; install full Xcode and run xcode-select." >&2
  exit 1
fi

ARCH="${1:-arm64}"
case "$ARCH" in
  arm64) TARGET_TRIPLE="arm64-apple-ios15.0-simulator" ;;
  x86_64) TARGET_TRIPLE="x86_64-apple-ios15.0-simulator" ;;
  *) echo "usage: $0 [arm64|x86_64]" >&2; exit 1 ;;
esac

APP_DIR="$DIR/build/ios-sim/UIKitMinimal.app"
mkdir -p "$APP_DIR"

nim c --mm:orc --hints:off \
  --os:ios --cpu:"$ARCH" --opt:size \
  --passC:"-target $TARGET_TRIPLE -isysroot $SDK_PATH" \
  --passL:"-target $TARGET_TRIPLE -isysroot $SDK_PATH -framework UIKit -framework Foundation -framework QuartzCore -framework CoreGraphics" \
  --path:"$REPO_ROOT" \
  -o:"$APP_DIR/UIKitMinimal" \
  "$DIR/main.nim"

cp "$DIR/Info.plist" "$APP_DIR/Info.plist"
/usr/libexec/PlistBuddy -c "Set :CFBundleExecutable UIKitMinimal" "$APP_DIR/Info.plist" >/dev/null
plutil -lint "$APP_DIR/Info.plist" >/dev/null

echo "Built $APP_DIR"
echo "Install on a booted simulator with:"
echo "  xcrun simctl install booted \"$APP_DIR\""
echo "  xcrun simctl launch booted org.nim.uikit.minimal"
