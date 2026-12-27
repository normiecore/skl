class_name Rules
extends RefCounted
## PLACEHOLDER. The rules of the game and nothing else: no nodes, no pictures, no clock or chance of its own. What is here
## now, seeds that grow where you touch, only shows how the parts join. Replace it and keep the shape:
##   - `state` is plain data, everything that is saved, and only this file changes it
##   - each thing a player can do is one function that answers what happened, {"did": ...} or {"no": why}
##   - what a no says is shown to the player, so it says what to do instead

const ROOM := 24  ## Seeds in one garden. Every list that grows needs a limit.
const GROWS_IN := 20.0  ## Seconds until a seed is a flower.
const APART := 44.0

var state := fresh()


static func fresh() -> Dictionary:
	return {"save_version": 1, "seeds": [], "picked": 0}


func plant(at: Vector2, now: float) -> Dictionary:
	if near(at) != -1:
		return {"no": "Something grows here already."}
	if state.seeds.size() >= ROOM:
		return {"no": "The garden is full. Pick a flower to make room."}
	state.seeds.append({"x": snappedf(at.x, 0.1), "y": snappedf(at.y, 0.1), "planted_utc": now})
	return {"did": "planted"}


func pick(which: int, now: float) -> Dictionary:
	var left := time_left(which, now)
	if left > 0.0:
		return {"no": "Still growing. About %d seconds more." % ceili(left)}
	state.seeds.remove_at(which)
	state.picked += 1
	return {"did": "picked"}


## What a touch at this spot does: its main job, the same every time.
func touch(at: Vector2, now: float) -> Dictionary:
	var which := near(at)
	return plant(at, now) if which == -1 else pick(which, now)


func near(at: Vector2) -> int:
	var best := -1
	var nearest := APART
	for i in state.seeds.size():
		var away := at.distance_to(Vector2(state.seeds[i].x, state.seeds[i].y))
		if away < nearest:
			nearest = away
			best = i
	return best


## Never longer than a whole wait, so a phone whose clock was moved harms nothing.
func time_left(which: int, now: float) -> float:
	return clampf(state.seeds[which].planted_utc + GROWS_IN - now, 0.0, GROWS_IN)
