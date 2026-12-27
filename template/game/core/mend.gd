class_name Mend
extends RefCounted
## Puts right a save with something missing or wrong in it, before the game uses it. Three rules:
##   - what is missing is made, so an older save opens
##   - what is wrong is made good or dropped, piece by piece, never the whole
##   - what this build doesn't know is left alone: it comes from a newer one
## Every new part of the state gets its lines here and a piece in tests/save_test.gd, `_lived_in`.


static func home(state: Dictionary) -> Dictionary:
	var good := Rules.fresh()
	for part: String in good:
		if not state.has(part) or not _is_like(state[part], good[part]):
			state[part] = good[part]
	state.picked = maxi(0, int(state.picked))
	state.seeds = state.seeds.filter(_is_seed).slice(0, Rules.ROOM)
	return state


static func _is_seed(it: Variant) -> bool:
	return it is Dictionary and _is_number(it.get("x")) and _is_number(it.get("y")) and _is_number(it.get("planted_utc"))


## Whole numbers may come back from JSON as decimals, so both count as numbers.
static func _is_like(a: Variant, b: Variant) -> bool:
	return _is_number(a) if _is_number(b) else typeof(a) == typeof(b)


static func _is_number(it: Variant) -> bool:
	return (it is int or it is float) and is_finite(it)
