"""Checks a finished Game.app for what App Store Connect turns down, before an upload is spent on it.

    python3 scripts/check_bundle.py path/to/Game.app BUILD_NUMBER
"""
import json
import os
import plistlib
import sys
from pathlib import Path

app, build = Path(sys.argv[1]), sys.argv[2]
kit = json.loads((Path(__file__).resolve().parent.parent / "kit.json").read_text())
info = plistlib.loads((app / "Info.plist").read_bytes())
icons = info.get("CFBundleIcons", {}).get("CFBundlePrimaryIcon", {})
checks = {
    f"bundle ID is {kit['bundle']}": info.get("CFBundleIdentifier") == kit["bundle"],
    f"build number is {build}": info.get("CFBundleVersion") == build,
    "version is filled in": info.get("CFBundleShortVersionString", "$")[0].isdigit(),
    f"both names are {kit['name']}": [info.get(k) for k in ("CFBundleDisplayName", "CFBundleName")] == [kit["name"]] * 2,
    "iPhone only": info.get("UIDeviceFamily") == [1],
    "stays upright on an iPhone": info.get("UISupportedInterfaceOrientations") == ["UIInterfaceOrientationPortrait"],
    # An iPhone app runs on iPads too. If it says it can only stand upright there, iPadOS 27 draws it on its side.
    "turns with an iPad": len(set(info.get("UISupportedInterfaceOrientations~ipad", []))) == 4,
    "launch screen": "UILaunchStoryboardName" in info,
    "encryption answer": info.get("ITSAppUsesNonExemptEncryption") is False,
    "permission texts are not blank": all(v for k, v in info.items() if k.endswith("UsageDescription")),
    "app icon": bool(icons.get("CFBundleIconFiles")) and (app / "Assets.car").exists(),
    "privacy manifest": (app / "PrivacyInfo.xcprivacy").exists(),
    "game data": (app / "Game.pck").exists(),
    # Without this Godot opens the game data by a path that starts where the program stands, and saving moves that for a moment.
    # Whatever is read just then comes back as nothing, which can end the game. It happened on real iPhones only.
    "game data is opened by its whole path": info.get("godot_path") == ".",
    "program": (app / "Game").exists(),
}
if os.environ.get("STORE_VERSION"):
    checks["store version is " + os.environ["STORE_VERSION"]] = info.get("CFBundleShortVersionString") == os.environ["STORE_VERSION"]
for name, passed in checks.items():
    print(("ok      " if passed else "::error::FAILED: ") + name)
print(f"{info.get('CFBundleDisplayName')} {info.get('CFBundleShortVersionString')} ({info.get('CFBundleVersion')}), "
      f"iOS {info.get('MinimumOSVersion')} or later, SDK {info.get('DTSDKName')}")
sys.exit(0 if all(checks.values()) else 1)
