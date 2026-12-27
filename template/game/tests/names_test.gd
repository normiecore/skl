extends "res://tests/play.gd"
## The title and the bundle ID are written in more than one place, because Godot and Apple each want their own. They agree.


func case_every_place_says_the_same() -> void:
	var kit: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(ProjectSettings.globalize_path("res://").path_join("../kit.json")))
	var export := ConfigFile.new()
	export.load("res://export_presets.cfg")
	check(ProjectSettings.get_setting("application/config/name") == kit.name, "the title in project.godot is the one in kit.json")
	check(export.get_value("preset.0.options", "application/bundle_identifier") == kit.bundle, "the bundle ID in export_presets.cfg is the one in kit.json")
	check(export.get_value("preset.0.options", "application/short_version") == ProjectSettings.get_setting("application/config/version"), "the version is the same in both")
	check(RegEx.create_from_string("^[a-z0-9]+(\\.[a-z0-9-]+)+$").search(kit.bundle) != null, "the bundle ID is small letters, digits and dots")
