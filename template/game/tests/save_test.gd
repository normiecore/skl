extends "res://tests/play.gd"
## What a player made is never lost. Damages saves in every way that is easy to think of and opens the game with each.

const WRONG := [null, true, -1, 1e300, "", "x", [], [null], {}, {"a": 1}]


## A save with one of everything in it. Put every new part of the state here.
func _lived_in() -> Dictionary:
	return {"save_version": 1, "picked": 3, "saved_utc": 1000.0, "saved_by": "1", "seeds": [
		{"x": 100.0, "y": 300.0, "planted_utc": 900.0}, {"x": 200.0, "y": 300.0, "planted_utc": 990.0}]}


func _put(text: String, at := SAVE) -> void:
	var file := FileAccess.open(at, FileAccess.WRITE)
	file.store_string(text)
	file.close()


func case_what_was_done_is_there_again() -> void:
	await start()
	await tap(Vector2(120, 400))
	await start()
	check(main.rules.state.seeds.size() == 1, "a seed is there after closing and opening")


func case_ended_in_the_middle_of_a_save() -> void:
	var whole := JSON.stringify(_lived_in())
	_put(whole.left(40))
	_put(whole, SAVE + ".last")
	await start()
	check(main.rules.state.picked == 3, "the last good save opens")
	await tap(Vector2(300, 500))
	check(main.save_file.kept().any(func(f: String) -> bool: return "unread_" in f), "the damaged one is kept, not written over")


func case_nothing_can_be_read() -> void:
	_put("not a save")
	await start()
	check("kept safe" in main.words.text, "the player is told")
	await tap(Vector2(300, 500))
	var kept: Array = main.save_file.kept()
	check(kept.size() == 1 and FileAccess.get_file_as_string(kept[0]) == "not a save", "and it is kept as it was")


func case_a_newer_save_is_left_alone() -> void:
	var newer := _lived_in()
	newer.save_version = SaveFile.CAN_READ + 1
	_put(JSON.stringify(newer))
	await start()
	check("update" in main.words.text, "the player is asked to update")
	await tap(Vector2(300, 500))
	main.save()
	check(FileAccess.get_file_as_string(SAVE) == JSON.stringify(newer), "and the save is as it was")


## Each piece missing, then each piece wrong in ten ways. The game has to open and be playable every time.
func case_every_piece_damaged() -> void:
	for at in _pieces(_lived_in(), []):
		for wrong: Variant in ["gone"] + WRONG:
			if at[0] == "save_version":
				continue  # Then it is no save, or a newer one. Both are above.
			var state := _lived_in()
			_damage(state, at, wrong)
			state = Mend.home(JSON.parse_string(JSON.stringify(state)))
			var rules := Rules.new()
			rules.state = state
			for i in state.seeds.size():
				rules.time_left(i, 2000.0)
			check(rules.touch(Vector2(300, 500), 2000.0).has("did"), "playable with %s as %s" % [at, wrong])
			check(not SaveFile.decode(JSON.stringify(state)).is_empty(), "can be saved with %s as %s" % [at, wrong])


## What an older build doesn't know comes from a newer one, and must still be there when that one opens the save again.
func case_what_we_do_not_know_is_carried_along() -> void:
	var state := _lived_in()
	state.from_the_future = {"a": 1}
	state.seeds[0].colour = "blue"
	_put(JSON.stringify(state))
	await start()
	main.save()
	var after: Dictionary = main.save_file.read()
	check(after.has("from_the_future") and after.seeds[0].get("colour") == "blue", "unknown parts stay")


func case_days_and_builds_are_kept() -> void:
	var file := SaveFile.new(SAVE)
	for day in 12:
		file.build = str(day / 6)
		check(file.write(_lived_in(), 1_800_000_000.0 + day * 86400.0), "saved")
	var names := file.kept().map(func(f: String) -> String: return f.get_file().get_slice("_", 0))
	check(names.count("day") == SaveFile.DAYS, "the last days are kept, and no more")
	check(names.count("before") == 1, "and the one from before the new build")


## Every save in tests/saves is from a build testers had. All of them open for good.
func case_saves_from_earlier_builds_open() -> void:
	for name in DirAccess.get_files_at("res://tests/saves"):
		if name.ends_with(".json"):
			await wipe()
			_put(FileAccess.get_file_as_string("res://tests/saves/" + name))
			var before: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(SAVE))
			await start()
			check(main.save_file.went == SaveFile.Went.WELL, name + " opens")
			check(main.rules.state.seeds.size() == before.seeds.size() and main.rules.state.picked == int(before.picked), name + " has all it had")


func _pieces(of: Variant, at: Array) -> Array:
	var out := []
	if of is Dictionary or of is Array:
		for key: Variant in (of.keys() if of is Dictionary else range(of.size())):
			out.append(at + [key])
			out.append_array(_pieces(of[key], at + [key]))
	return out


func _damage(state: Dictionary, at: Array, wrong: Variant) -> void:
	var inside: Variant = state
	for key: Variant in at.slice(0, -1):
		inside = inside[key]
	if wrong is String and wrong == "gone":
		if inside is Array:
			inside.remove_at(at[-1])
		else:
			inside.erase(at[-1])
	else:
		inside[at[-1]] = wrong
