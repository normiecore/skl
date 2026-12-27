class_name Luck
extends RefCounted
## The only place that chance comes from. SEED=12 makes it come out the same way each time.

static var _rng := _make()


static func _make() -> RandomNumberGenerator:
	var rng := RandomNumberGenerator.new()
	if OS.has_environment("SEED"):
		rng.seed = OS.get_environment("SEED").to_int()
	else:
		rng.randomize()
	return rng


static func between(low: float, high: float) -> float:
	return _rng.randf_range(low, high)


static func pick(from: Array) -> Variant:
	return from[_rng.randi_range(0, from.size() - 1)] if not from.is_empty() else null


static func is_lucky(chance: float) -> bool:
	return _rng.randf() < chance
