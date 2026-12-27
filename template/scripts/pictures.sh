#!/bin/bash
# Saves pictures of the game in build/pictures, one for each size of phone. Needs a screen, or Linux with xvfb-run.
set -euo pipefail
cd "$(dirname "$0")/.."
godot="$(scripts/install-godot.sh)"
mkdir -p build/pictures
export TO="$PWD/build/pictures" TEST_CLOCK=1798711200 SEED=1
"$godot" --headless --path game --import > /dev/null 2>&1 || true
show=()
if [ "$(uname)" = Linux ] && [ -z "${DISPLAY:-}" ]; then show=(xvfb-run -a -s "-screen 0 1280x1280x24"); fi
"${show[@]}" "$godot" --path game --rendering-method gl_compatibility --rendering-driver opengl3 --audio-driver Dummy --fixed-fps 60 -s res://tests/shot.gd
ls "$TO"
