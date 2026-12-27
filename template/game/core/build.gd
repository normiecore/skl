class_name Build
extends RefCounted
## Which build this is. scripts/export-ios.sh writes the number into build.txt.


static func number() -> String:
	return FileAccess.get_file_as_string("res://build.txt").strip_edges() if FileAccess.file_exists("res://build.txt") else "dev"


static func is_for_testers() -> bool:
	return ProjectSettings.get_setting("game/test_version", false)
