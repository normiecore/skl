extends "res://tests/play.gd"
## The rules by themselves, without a picture, and what holds the parts apart.


func case_a_seed_grows_and_is_picked() -> void:
	var rules := Rules.new()
	var spot := Vector2(100, 200)
	check(rules.touch(spot, 1000.0).get("did") == "planted", "a touch on bare ground plants")
	check(rules.touch(spot, 1001.0).has("no"), "it can't be picked before it has grown")
	check(rules.touch(spot, 1000.0 + Rules.GROWS_IN).get("did") == "picked", "a grown one is picked")
	check(rules.state.picked == 1 and rules.state.seeds.is_empty(), "and it is counted once")


func case_a_full_garden_says_what_to_do() -> void:
	var rules := Rules.new()
	for i in Rules.ROOM:
		rules.plant(Vector2(i * Rules.APART * 1.1, 0), 0.0)
	var came := rules.touch(Vector2(0, 500), 1.0)
	check("Pick" in came.get("no", ""), "a no says what to do instead")


func case_moving_the_clock_harms_nothing() -> void:
	var rules := Rules.new()
	rules.plant(Vector2(100, 200), 1_000_000.0)
	check(rules.time_left(0, 5.0) <= Rules.GROWS_IN, "a clock put back never makes a wait longer than it was")


## Time and chance come from one place each. Otherwise a failure can't be made to happen again.
func case_nobody_else_asks_for_time_or_chance() -> void:
	var asks := RegEx.create_from_string("Time\\.get_(unix|datetime|date|time|ticks)|\\brand[if]|\\brandomize\\(|pick_random|\\.shuffle\\(")
	for file in _scripts("res://"):
		if file.get_file() in ["clock.gd", "luck.gd"] or file.begins_with("res://tests/"):
			continue
		var line := 0
		for text in FileAccess.get_file_as_string(file).split("\n"):
			line += 1
			check(asks.search(text) == null, "%s:%d asks for time or chance by itself. Use Clock or Luck" % [file, line])


## The rules can be played for months without a picture, as long as they know nothing of one.
func case_the_rules_know_no_picture() -> void:
	for file in _scripts("res://core"):
		var text := FileAccess.get_file_as_string(file)
		check(RegEx.create_from_string("(?m)^extends (Node|Control|Canvas|Sprite)").search(text) == null, file + " is part of the picture and not of the rules")


func _scripts(folder: String) -> Array[String]:
	var out: Array[String] = []
	for name in DirAccess.get_files_at(folder):
		if name.ends_with(".gd"):
			out.append(folder.path_join(name))
	for name in DirAccess.get_directories_at(folder):
		if not name.begins_with("."):
			out.append_array(_scripts(folder.path_join(name)))
	return out
