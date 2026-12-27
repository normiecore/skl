class_name Sizes
extends RefCounted
## How large words and buttons are, and where on the screen they may stand. One unit is at least one point on every phone.

const SMALLEST := 11  ## No words smaller than this, whatever the player chose.
const FINGER := 44.0  ## No button smaller than this.
const STEPS := [0.85, 1.0, 1.15, 1.3, 1.5]  ## What a player can choose for words. A button never shrinks with them.

static var words := OS.get_environment("WORDS").to_float() if OS.has_environment("WORDS") else 1.0


static func pt(size: float) -> int:
	return maxi(SMALLEST, roundi(size * words))


## The part of the screen that no notch, corner or home bar covers. NOTCH=59,34 pretends in tests.
static func safe(of: Viewport) -> Rect2:
	var all := of.get_visible_rect()
	var top := 0.0
	var bottom := 0.0
	if OS.has_environment("NOTCH"):
		var said := OS.get_environment("NOTCH").split(",")
		top = said[0].to_float()
		bottom = said[1].to_float()
	elif OS.has_feature("mobile"):
		var window := Vector2(DisplayServer.window_get_size())
		var free := DisplayServer.get_display_safe_area()
		top = free.position.y / window.y * all.size.y
		bottom = (window.y - free.end.y) / window.y * all.size.y
	return Rect2(all.position + Vector2(0, top), all.size - Vector2(0, top + bottom))
