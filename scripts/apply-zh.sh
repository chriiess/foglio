#!/bin/zsh
# Applies the Simplified Chinese localization in this repository to a
# Foglio.app downloaded from GetFoglio/foglio (after an app update, re-run it).
#
# Usage: ./scripts/apply-zh.sh [path/to/Foglio.app]   (default: /Applications/Foglio.app)
#
# What it does: copies app/Resources/zh-Hans.lproj into the bundle, adds
# zh-Hans to CFBundleLocalizations (so macOS picks the Chinese UI on a zh-Hans
# system), then re-signs the app ad-hoc — exactly like the official build.
set -e
ROOT=${0:A:h:h}
APP=${1:-/Applications/Foglio.app}
[ -d "$APP" ] || { echo "Foglio.app not found: $APP" >&2; exit 1; }

# Quit Foglio first if it is running (a running app must not be modified).
osascript -e 'tell application "Foglio" to quit' >/dev/null 2>&1 || true
sleep 1

mkdir -p "$APP/Contents/Resources/zh-Hans.lproj"
cp "$ROOT/app/Resources/zh-Hans.lproj/Localizable.strings" \
   "$APP/Contents/Resources/zh-Hans.lproj/Localizable.strings"

if ! plutil -p "$APP/Contents/Info.plist" | grep -q 'zh-Hans'; then
  plutil -replace CFBundleLocalizations -json '["en","it","zh-Hans"]' "$APP/Contents/Info.plist" 2>/dev/null \
    || plutil -insert CFBundleLocalizations -json '["en","it","zh-Hans"]' "$APP/Contents/Info.plist"
fi

plutil -lint "$APP/Contents/Info.plist" >/dev/null
codesign --force --sign - "$APP" >/dev/null 2>&1
codesign --verify "$APP"

echo "✓ 已套用简体中文：$APP"
echo "  重新打开 Foglio 即可看到中文界面（界面语言跟随系统语言）。"
