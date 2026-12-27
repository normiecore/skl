extends "res://tests/play.gd"
## Somebody who knows nothing and touches everything. Every touch must be answered, by something seen or heard, and the game
## must be as playable afterwards as before. With LONG=1 it goes on for much longer. `scripts/test.py --long` does that.


func case_every_touch_is_answered() -> void:
	await start("smallest")
	for y in range(12, int(screen().size.y), 48):
		for x in range(12, int(screen().size.x), 48):
			var before := heard.size()
			await tap(Vector2(x, y))
			check(heard.size() > before, "nothing answered a touch at %d, %d" % [x, y])


func case_touching_at_random() -> void:
	await start()
	for i in 2000 if OS.has_environment("LONG") else 150:
		var before := heard.size()
		var at := Vector2(Luck.between(1, screen().size.x - 1), Luck.between(1, screen().size.y - 1))
		await tap(at)
		check(heard.size() > before, "nothing answered touch %d, at %s" % [i, at])
		if Luck.is_lucky(0.1):
			Clock.skipped += Luck.between(1, 100)
		if Luck.is_lucky(0.02):
			await start(Luck.pick(PHONES.keys()))
	check(not main.save_file.read().is_empty(), "and it can still be saved and opened")
