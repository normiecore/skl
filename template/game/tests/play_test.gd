extends "res://tests/play.gd"
## One whole round by touch, as a player does it. Make this the real round of your game: begin, do the main thing, get
## something for it, stop, come back.


func case_one_round() -> void:
	await start()
	check(main.words.text != "", "somebody new is told what to do")
	var spot := Vector2(150, 400)
	await tap(spot)
	check(heard == ["planted"], "a touch plants: %s" % [heard])
	await tap(spot)
	check("growing" in main.words.text, "it says why not yet")
	Clock.skipped += Rules.GROWS_IN
	await tap(spot)
	check(heard.back() == "picked", "a grown flower is picked")
	await frames(2)
	check(main.count.text.begins_with("1"), "and counted")


func case_growing_goes_on_while_away() -> void:
	await start()
	await tap(Vector2(150, 400))
	await stop()
	Clock.skipped += 3600.0
	await start()
	await tap(Vector2(150, 400))
	check(heard == ["picked"], "it grew while nobody was there")
