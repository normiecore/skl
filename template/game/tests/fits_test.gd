extends "res://tests/play.gd"
## Every page on the smallest and largest phone, with the usual and the largest words: nothing cut off, nothing under the
## notch, no button too small, none on top of another. A NEW PAGE NEEDS A LINE IN `pages`.

const NOTCH := {"smallest": "20,0", "usual": "59,34", "largest": "62,34"}


func pages() -> Dictionary:
	return {
		"the game": func() -> void: pass,
		"longest words": func() -> void: main.say("This phone is full, so the game can't be saved. Please make some room."),
		"how it runs": func() -> void: main._show_page(true),
	}


func case_every_page_fits() -> void:
	for phone: String in PHONES:
		OS.set_environment("NOTCH", NOTCH[phone])
		for size: float in [Sizes.STEPS.min(), 1.0, Sizes.STEPS.max()]:
			Sizes.words = size
			for name: String in pages():
				await start(phone)
				pages()[name].call()
				await frames(3)
				_look("%s, %s phone, words %s" % [name, phone, size])
	Sizes.words = 1.0
	OS.unset_environment("NOTCH")


func _look(where: String) -> void:
	var safe := Sizes.safe(root).grow(0.5)
	var buttons: Array[Control] = []
	for it: Node in main.find_children("*", "Control", true, false):
		if not it.is_visible_in_tree() or not (it is Label or it is BaseButton):
			continue
		var box: Rect2 = it.get_global_rect()
		var name := "'%s'" % it.text.left(30)
		if it.text != "":
			check(safe.encloses(box), "%s: %s is off the screen or under the notch" % [where, name])
			check(it.get_theme_font_size("font_size") >= Sizes.SMALLEST, "%s: %s is too small to read" % [where, name])
		if it is Label:
			check(it.get_line_count() * it.get_line_height() <= box.size.y + 1.0, "%s: %s is cut off" % [where, name])
		else:
			check(box.size.x >= Sizes.FINGER and box.size.y >= Sizes.FINGER, "%s: %s is too small to touch" % [where, name])
			for other in buttons:
				check(not other.get_global_rect().intersects(box), "%s: %s lies over '%s'" % [where, name, other.text])
			buttons.append(it)
