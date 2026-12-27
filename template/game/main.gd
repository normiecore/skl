extends Node2D
## PLACEHOLDER picture and touch, around the real joins: it opens the save, turns touches into rules, shows what came of
## them, and saves. Keep the joins when you replace the rest.

signal answered(what: String)  ## After every touch, with what the player saw or heard. tests/stranger_test.gd listens.

const GROUND := Color(0.15, 0.33, 0.36)

var rules := Rules.new()
var save_file := SaveFile.new(OS.get_environment("SAVE_AT") if OS.has_environment("SAVE_AT") else "user://game.json")
var gauge := Gauge.new()
var words := Label.new()
var count := Label.new()
var page := PanelContainer.new()
var page_words := Label.new()
var how := Button.new()
var close := Button.new()
var may_save := true
var _said_for := 0.0
var _grown := {}  ## How large each seed is drawn, so that it moves there and doesn't jump.


func _ready() -> void:
	RenderingServer.set_default_clear_color(GROUND)
	save_file.build = Build.number()
	add_child(gauge)
	_lay_out()
	get_viewport().size_changed.connect(_place)
	_open()
	print("Ready: %s %s" % [ProjectSettings.get_setting("application/config/name"), Build.number()])
	print("Saved and read back: %s" % ("yes" if save() and not save_file.read().is_empty() else "no"))


func _open() -> void:
	var state := save_file.read()
	match save_file.went:
		SaveFile.Went.NEWER:
			may_save = false  # Whatever is done now is not kept, and the save waits for its own build.
			say("This was saved by a newer version. Please update the game to go on.", INF)
		SaveFile.Went.UNREAD:
			say("Your garden couldn't be opened. It is kept safe, and here is a new one.", 12.0)
		SaveFile.Went.BACK:
			say("The last save was damaged, so this is the one before.", 8.0)
		SaveFile.Went.FIRST:
			say("Touch the ground.", 20.0)
	if not state.is_empty():
		rules.state = Mend.home(state)


func save() -> bool:
	if not may_save:
		return true
	if save_file.write(rules.state, Clock.now()):
		return true
	say("This phone is full, so the game can't be saved. Please make some room.", 12.0)
	return false


func _notification(what: int) -> void:
	if what in [NOTIFICATION_APPLICATION_PAUSED, NOTIFICATION_WM_CLOSE_REQUEST, NOTIFICATION_WM_GO_BACK_REQUEST] and is_node_ready():
		save()


## Only a touch nothing else took: buttons and pages come first.
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if page.visible:
			_show_page(false)
			return
		var came := rules.touch(event.position, Clock.now())
		if came.has("no"):
			say(came.no)
			answered.emit(came.no)
		else:
			say("")
			answered.emit(came.did)
			save()


func _process(delta: float) -> void:
	_said_for -= delta
	if _said_for <= 0.0:
		words.text = ""
	count.text = "%d picked" % rules.state.picked
	queue_redraw()


func _draw() -> void:
	for i in rules.state.seeds.size():
		var seed: Dictionary = rules.state.seeds[i]
		var at := Vector2(seed.x, seed.y)
		var left := rules.time_left(i, Clock.now())
		var grown: float = lerpf(_grown.get(at, 0.0), 1.0 - 0.75 * left / Rules.GROWS_IN, 0.12)
		_grown[at] = grown
		if left <= 0.0:  # Ripe is told by its shape as well as its colour.
			for petal in 5:
				draw_circle(at + Vector2.from_angle(TAU * petal / 5.0) * 13.0 * grown, 9.0 * grown, Color(0.95, 0.72, 0.55))
		draw_circle(at, 10.0 * grown, Color(0.94, 0.84, 0.6))


func say(text: String, seconds := 4.0) -> void:
	words.text = text
	_said_for = seconds


func _lay_out() -> void:
	var over := CanvasLayer.new()
	add_child(over)
	for label: Label in [words, count, page_words]:
		label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	words.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	words.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	how.text = "How it runs"
	how.visible = Build.is_for_testers()
	how.pressed.connect(func() -> void: _show_page(true))
	close.text = "Copy and close"
	close.pressed.connect(func() -> void:
		DisplayServer.clipboard_set(page_words.text)
		_show_page(false))
	var rows := VBoxContainer.new()
	rows.add_theme_constant_override("separation", 12)
	rows.add_child(page_words)
	rows.add_child(close)
	page.add_child(rows)
	for paper: Control in [page, rows]:
		paper.mouse_filter = Control.MOUSE_FILTER_IGNORE  # A touch on it goes through and closes the page, like one beside it.
	page.visible = false
	for each: Control in [words, count, how, page]:
		over.add_child(each)
	for button: Button in [how, close]:
		button.focus_mode = Control.FOCUS_NONE
		button.custom_minimum_size = Vector2(Sizes.FINGER, Sizes.FINGER)
	_place()


func _place() -> void:
	var safe := Sizes.safe(get_viewport()).grow(-16.0)
	for each: Control in [words, count, page_words, how, close]:
		each.add_theme_font_size_override("font_size", Sizes.pt(16))
	how.reset_size()
	how.position = Vector2(safe.end.x - how.size.x, safe.position.y)
	count.position = safe.position + Vector2(0, 10)
	count.size = Vector2(safe.size.x - how.size.x - 12.0, 0)
	words.size = Vector2(safe.size.x, 120)
	words.position = Vector2(safe.position.x, safe.end.y - 120)
	page.size = Vector2(safe.size.x, 0)
	page.position = Vector2(safe.position.x, safe.position.y + safe.size.y * 0.3)


func _show_page(on: bool) -> void:
	page.visible = on
	if on:
		page_words.text = gauge.says()
	answered.emit("page opened" if on else "page closed")
