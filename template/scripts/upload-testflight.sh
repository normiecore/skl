#!/bin/bash
# Signs build/Game.xcarchive and uploads it to TestFlight. Mac only. Reads ASC_KEY_ID, ASC_ISSUER_ID, ASC_KEY_P8 and
# APPLE_TEAM_ID from the environment.
set -euo pipefail
cd "$(dirname "$0")/.."
umask 077
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
key="$work/AuthKey_$ASC_KEY_ID.p8"
printf '%s\n' "$ASC_KEY_P8" > "$key"
# A build marked "internal only" can never go to outside testers or the App Store. OUTSIDE=true leaves the mark off.
if [ -n "${STORE_VERSION:-}" ] || [ "${OUTSIDE:-}" = true ]; then internal=false; else internal=true; fi
# REHEARSE=true signs it the same way and keeps it here.
if [ "${REHEARSE:-}" = true ]; then destination=export; else destination=upload; fi
cat > "$work/ExportOptions.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>method</key><string>app-store-connect</string>
  <key>destination</key><string>$destination</string>
  <key>teamID</key><string>$APPLE_TEAM_ID</string>
  <key>signingStyle</key><string>automatic</string>
  <key>manageAppVersionAndBuildNumber</key><false/>
  <key>testFlightInternalTestingOnly</key><$internal/>
  <key>uploadSymbols</key><true/>
</dict>
</plist>
PLIST
xcodebuild -exportArchive -archivePath build/Game.xcarchive \
  -exportOptionsPlist "$work/ExportOptions.plist" -exportPath "$work/export" \
  -allowProvisioningUpdates -authenticationKeyPath "$key" -authenticationKeyID "$ASC_KEY_ID" -authenticationKeyIssuerID "$ASC_ISSUER_ID" \
  2>&1 | sed -E 's/(Distribution|Development): [^"()]*/\1: .../g' | tee build/upload.log  # A certificate has its owner's name.
if [ "$destination" = export ]; then
  echo "Rehearsed. It is signed, and nothing was uploaded."
else
  echo "Uploaded. It appears in TestFlight once Apple has finished with it, usually 5 to 30 minutes."
fi
