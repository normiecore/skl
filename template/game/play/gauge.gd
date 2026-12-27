class_name Gauge
extends Node
## How the game runs on this phone: frames, the longest pause, what a view costs. Testers read it and copy it into their
## feedback. It is the only way to know, because no computer stands in for a phone.

var frames := 0
var seconds := 0.0
var slow := 0  ## Frames that took longer than two should.
var longest := 0.0  ## Milliseconds, since this was opened or the game came back to the front.
var draws := 0
var triangles := 0
var _skip := 30  ## The first frames after opening or coming back say nothing about play.


func _process(delta: float) -> void:
	if _skip > 0:
		_skip -= 1
		return
	frames += 1
	seconds += delta
	slow += int(delta > 2.0 / 60.0)
	longest = maxf(longest, delta * 1000.0)
	draws = maxi(draws, int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)))
	triangles = maxi(triangles, int(Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME)))


func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_RESUMED:
		_skip = 30


func says() -> String:
	return "%.1f frames a second over %d minutes\nLongest pause %d ms, slow frames %d\nMost in one view: %d draws, %d triangles\n%s, iOS %s, %s" % [
		frames / maxf(seconds, 0.001), int(seconds / 60.0), int(longest), slow, draws, triangles,
		OS.get_model_name(), OS.get_version(), Build.number()]
