#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$DIR/../.." && pwd)"
SDK_PATH="$(xcrun --sdk macosx --show-sdk-path)"

APP="$DIR/build/catalyst/UIKitMinimal.app"
ARCH="$(uname -m)"
TARGET_TRIPLE="$ARCH-apple-ios14.0-macabi"

pkill -f "UIKitMinimal.app/Contents/MacOS" 2>/dev/null || true
rm -rf ~/Library/Saved\ Application\ State/org.nim.uikit.minimal*.savedState

mkdir -p "$APP/Contents/MacOS"

nim c --mm:orc --hints:off --path:"$REPO_ROOT" \
  --passC:"-target $TARGET_TRIPLE -isysroot $SDK_PATH" \
  --passL:"-target $TARGET_TRIPLE -isysroot $SDK_PATH -F$SDK_PATH/System/iOSSupport/System/Library/Frameworks -framework UIKit -framework Foundation -framework QuartzCore -framework CoreGraphics" \
  -o:"$APP/Contents/MacOS/uikit_minimal" \
  "$DIR/main.nim"

cp "$DIR/Info.plist" "$APP/Contents/Info.plist"
codesign --force --deep --sign - "$APP"

open "$APP"
echo "Launched $APP"
