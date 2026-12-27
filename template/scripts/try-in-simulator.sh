#!/bin/bash
# Opens the finished iPhone app in a simulator and fails unless it starts, and can save and read back. Mac with Apple silicon.
#   scripts/try-in-simulator.sh path/to/Game.app
# Tests on Linux only pretend to be a phone. WHATEVER THEY PRETEND, ask the real thing for once, here: have the game print
# a line about it at the start of a test version, and look for that line below.
# Godot's own simulator library is Intel only, so this takes the real iPhone program and relabels a copy for the simulator.
set -euo pipefail
cd "$(dirname "$0")/.."
work=build/simulator
simctl() { perl -e 'alarm shift; exec @ARGV' "${LIMIT:-240}" xcrun simctl "$@"; }  # The simulator sometimes never answers.
rm -rf "$work"
mkdir -p "$work"
app="$work/Game.app"
cp -R "$1" "$app"
xcrun vtool -arch arm64 -set-build-version iossim 15.0 "$(xcrun --sdk iphonesimulator --show-sdk-version)" -replace -output "$work/program" "$app/Game"
mv "$work/program" "$app/Game"
chmod +x "$app/Game"
plutil -replace CFBundleSupportedPlatforms -json '["iPhoneSimulator"]' "$app/Info.plist"
plutil -replace DTPlatformName -string iphonesimulator "$app/Info.plist"
id="$(plutil -extract CFBundleIdentifier raw "$app/Info.plist")"
rm -rf "$app/_CodeSignature" "$app/embedded.mobileprovision"
phone="$(xcrun simctl list devices available -j | python3 -c '
import json, sys
found = [d["udid"] for r, ds in json.load(sys.stdin)["devices"].items() if "iOS" in r for d in ds if d["name"].startswith("iPhone")]
print(found[-1])')"
trap 'simctl shutdown "$phone" > /dev/null 2>&1 || true' EXIT
# The simulator lacks Metal features Godot's phone renderer needs, so the game is started without drawing.
plutil -insert godot_cmdline -json '["--verbose", "--headless"]' "$app/Info.plist"
codesign --force --sign - --timestamp=none "$app"

for try in 1 2 3; do
  # Now and then the simulator itself stops answering. The next try gets one started afresh. A fault in the game fails all three.
  simctl shutdown "$phone" > /dev/null 2>&1 || true
  simctl boot "$phone" || true
  LIMIT=600 simctl bootstatus "$phone" -b > "$work/boot-$try.log" || continue
  simctl install "$phone" "$app" || continue
  log="$work/try-$try.log"
  # Godot's words go to the phone's own log, and not always to the terminal. Both are read.
  xcrun simctl spawn "$phone" log stream --level debug --style compact --predicate 'process == "Game" AND subsystem == "'"$id"'"' > "$log" 2>&1 &
  listening=$!
  sleep 3
  xcrun simctl launch --console-pty --terminate-running-process "$phone" "$id" > "$log.out" 2>&1 &
  playing=$!
  for _ in $(seq 40); do
    sleep 2
    if grep -aqE "Saved and read back: (yes|no)" "$log" "$log.out"; then break; fi
  done
  sleep 3
  LIMIT=30 simctl terminate "$phone" "$id" > /dev/null 2>&1 || true
  kill $listening $playing 2> /dev/null || true
  if grep -aqE "Saved and read back: yes" "$log" "$log.out" && ! grep -aqE "SCRIPT ERROR" "$log" "$log.out"; then
    echo "ok      $(cat "$log" "$log.out" | grep -aoE "Ready: .*" | sed -n 1p)"
    echo "ok      it saved, and read it back"
    exit 0
  fi
  echo "Try $try: the game did not say it was ready"
done
grep -ahE "ERROR|Ready|Saved" "$work"/try-*.log "$work"/try-*.out | cut -c1-400 | sed -n 1,40p || true
tail -30 "$work"/try-3.log.out 2> /dev/null || true
find ~/Library/Logs/DiagnosticReports -name "*.ips" -mmin -30 2> /dev/null || true
echo "::error::The finished app did not start, or could not save"
exit 1
