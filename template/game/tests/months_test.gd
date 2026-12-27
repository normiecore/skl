extends "res://tests/play.gd"
## Plays by the rules alone, without a picture, for as long as the game promises to last, and prints what is dull as well as
## what is broken. Give it habits as the game gets some: daily, weekly, in a hurry, only builds. LONG=1 plays a year.
## Before believing a gap, check that this player could do what a person would.


func case_a_long_time() -> void:
	var rules := Rules.new()
	var now := 1_800_000_000.0
	var last_new := 0
	var most := 0
	var days := 365 if OS.has_environment("LONG") else 30
	for day in days:
		for touch in 40:
			rules.touch(Vector2(Luck.between(20, 355), Luck.between(100, 600)), now)
			now += 5.0
		if rules.state.seeds.size() > most:
			most = rules.state.seeds.size()
			last_new = day
		var text := JSON.stringify(rules.state)
		check(text.length() < 200_000, "the save grows too large: %d by day %d" % [text.length(), day])
		rules.state = Mend.home(SaveFile.decode(text))
		now += 86400.0 - 200.0
	check(rules.state.picked > days, "something is still got after %d days" % days)
	print("%d days: %d picked, the last new thing on day %d, a save of %d letters" % [days, rules.state.picked, last_new, JSON.stringify(rules.state).length()])
