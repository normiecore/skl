#!/bin/bash
# Builds build/Game.xcarchive from the exported Xcode project. Mac only.
#   scripts/archive-ios.sh BUILD_NUMBER [extra xcodebuild settings]
set -euo pipefail
cd "$(dirname "$0")/.."
build_number="$1"
shift
info=build/ios/Game/Game-Info.plist
if [ -n "${APPLE_TEAM_ID:-}" ]; then sed -i '' "s/TEAMID0000/$APPLE_TEAM_ID/g" build/ios/Game/*.entitlements; fi
# The project is called Game whatever the title is, and iOS would take the app's short name from it.
plutil -replace CFBundleName -string "$(python3 -c 'import json; print(json.load(open("kit.json"))["name"])')" "$info"
# Godot has one answer for every device, and it is "any way up", for the iPad. An iPhone stays upright.
# For a game that is held sideways, change this line and the check in check_bundle.py.
plutil -replace UISupportedInterfaceOrientations -json '["UIInterfaceOrientationPortrait"]' "$info"
xcodebuild -project build/ios/Game.xcodeproj -scheme Game -configuration Release \
  -destination 'generic/platform=iOS' -archivePath build/Game.xcarchive \
  CURRENT_PROJECT_VERSION="$build_number" "$@" archive > build/archive.log 2>&1 \
  || { grep -m 30 -E 'error:|Undefined symbol' build/archive.log || true; tail -60 build/archive.log; exit 1; }
python3 scripts/check_bundle.py build/Game.xcarchive/Products/Applications/Game.app "$build_number"
