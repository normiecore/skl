extends SceneTree
## What every played test begins with: the real game, a phone of its own with nothing on it, and fingers.
## A test extends this and has functions called case_...(). Each gets a fresh game. Any check that fails, and any script
## error, fails the test. scripts/test.py runs them with a fixed frame rate, clock and luck.

const PHONES := {"smallest": Vector2i(375, 667), "usual": Vector2i(393, 852), "largest": Vector2i(440, 956)}
const SAVE := "user://test.json"

var main: Node
var heard: Array[String] = []  ## What touches were answered with, since the last start.
var failures := 0
var _case := ""


func _initialize() -> void:
	OS.set_environment("SAVE_AT", SAVE)
	await process_frame
	for method in get_method_list():
		if method.name.begins_with("case_"):
			_case = method.name
			await wipe()
			await call(method.name)
			await stop()
	print("Passed" if failures == 0 else "%d failed" % failures)
	quit(mini(failures, 1))


func check(is_so: bool, what: String) -> void:
	if not is_so:
		failures += 1
		print("FAILED: %s: %s" % [_case, what])


## Opens the game, with whatever is saved on this phone.
func start(phone := "usual") -> void:
	await stop()
	root.size = PHONES[phone]
	heard.clear()
	main = (load("res://main.tscn") as PackedScene).instantiate()
	main.answered.connect(func(what: String) -> void: heard.append(what))
	root.add_child(main)
	await frames(3)


func stop() -> void:
	if main != null:
		main.queue_free()
		main = null
		await frames(2)


## A phone with nothing on it.
func wipe() -> void:
	await stop()
	Clock.skipped = 0.0
	var folder := SAVE.get_basename() + "_kept"
	for file: String in [SAVE, SAVE + ".new", SAVE + ".last"]:
		if FileAccess.file_exists(file):
			DirAccess.remove_absolute(file)
	if DirAccess.dir_exists_absolute(folder):
		for name in DirAccess.get_files_at(folder):
			DirAccess.remove_absolute(folder + "/" + name)


func frames(many: int) -> void:
	for i in many:
		await process_frame


## A finger down and up again, as a phone reports it.
func tap(at: Vector2) -> void:
	for down in [true, false]:
		var touch := InputEventScreenTouch.new()
		touch.position = root.get_final_transform() * at
		touch.pressed = down
		Input.parse_input_event(touch)
		Input.flush_buffered_events()
		await frames(2)


func press(button: Control) -> void:
	await tap(button.get_global_rect().get_center())


## The size of the picture in the game's own units.
func screen() -> Rect2:
	return root.get_visible_rect()
