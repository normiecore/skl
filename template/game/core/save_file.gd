class_name SaveFile
extends RefCounted
## Keeps what a player made, and never loses it.
##
## A new save goes to `.new`, is read back, and only then takes the place of the old one, which becomes `.last`. So whenever
## the game is ended, one of the three is whole. `<name>_kept/` holds older ones: from each of the last days, from before
## each of the last new builds, and any file that couldn't be read. Nothing is written over something that can't be read.
##
## SAVING SOMETHING NEW
##   1. Give it its own name in Rules.fresh(). Never give an old name a new meaning.
##   2. Say in core/mend.gd what a good one looks like, and damage it in tests/save_test.gd.
##   3. Plain JSON only: text keys, numbers, text, true or false, lists.
##   4. An id that has shipped is never renamed or used for something else.
##   5. Would the build testers have now spoil it (drop it, move it, misread it)? Then raise CAN_READ, and let version_of()
##      give the higher number only to saves that hold the new thing. Older builds then leave them alone and ask for the update.
##   6. After a build that changed what is saved, keep one of its saves in tests/saves.

const CAN_READ := 1  ## The newest save_version this build can open.
const DAYS := 7
const BUILDS := 3
const UNREAD := 10

enum Went { WELL, FIRST, BACK, UNREAD, NEWER }  ## FIRST: there was none. BACK: an older copy was opened. UNREAD, NEWER: none could be.

var path: String
var build := ""
var went := Went.FIRST


func _init(at := "user://game.json") -> void:
	path = at


## The oldest build that can open this save without spoiling it. See 5 above.
static func version_of(_state: Dictionary) -> int:
	return 1


## The saved state, or nothing. `went` says why. Reading changes nothing, so it can be tried again.
func read() -> Dictionary:
	went = Went.FIRST
	for file: String in [path, path + ".new", path + ".last"]:
		if not FileAccess.file_exists(file):
			continue
		var text := FileAccess.get_file_as_string(file)
		if is_newer(text):  # Whole, and waiting for its own build. An older copy must not open in its place without a word.
			went = Went.NEWER
			return {}
		var state := decode(text)
		if not state.is_empty():
			went = Went.WELL if file == path else Went.BACK
			return state
		if not file.ends_with(".new"):  # A `.new` that can't be read was only half written. Nothing is lost with it.
			went = Went.UNREAD
	if went == Went.UNREAD:
		for file in kept():
			var state := decode(FileAccess.get_file_as_string(file))
			if not state.is_empty():
				went = Went.BACK
				return state
	return {}


## Whether it is safely on the phone. If not, what was there before still is, and the player should be told.
func write(state: Dictionary, now: float) -> bool:
	state.save_version = version_of(state)
	state.saved_utc = now
	state.saved_by = build
	var text := JSON.stringify(state, " ")
	if decode(text).is_empty():
		push_error("This would not open again, so the last good save stays.")
		return false
	if not _put_down(text, path + ".new") and not (_make_room() and _put_down(text, path + ".new")):
		return false
	if FileAccess.file_exists(path):
		var before := decode(FileAccess.get_file_as_string(path))
		if before.is_empty():
			if not _set_aside(now):
				return false
		else:
			_keep_older(before, now)
			DirAccess.rename_absolute(path, path + ".last")
	return DirAccess.rename_absolute(path + ".new", path) == OK


## Older saves and any that could not be read, the newest first.
func kept() -> Array[String]:
	var out: Array[String] = []
	if DirAccess.dir_exists_absolute(_folder()):
		for name in DirAccess.get_files_at(_folder()):
			if name.ends_with(".json"):
				out.append(_folder() + "/" + name)
	out.sort_custom(func(a: String, b: String) -> bool:
		return [FileAccess.get_modified_time(a), a] > [FileAccess.get_modified_time(b), b])
	return out


## Starting again keeps what there was.
func start_again(now: float) -> bool:
	if FileAccess.file_exists(path) and not _set_aside(now):
		return false
	for file: String in [path + ".last", path + ".new"]:
		if FileAccess.file_exists(file):
			DirAccess.remove_absolute(file)
	return true


static func is_newer(text: String) -> bool:
	var read: Variant = _parsed(text)
	return read is Dictionary and read.get("save_version") is float and read.save_version > CAN_READ


static func decode(text: String) -> Dictionary:
	var read: Variant = _parsed(text)
	if read is Dictionary and read.get("save_version") is float and read.save_version >= 1.0 and read.save_version <= CAN_READ:
		return read
	return {}


static func _parsed(text: String) -> Variant:
	var json := JSON.new()  # JSON.parse_string would print an error for each damaged file.
	return json.data if json.parse(text) == OK else null


## Whether all of it is there. What is on a full phone may be only the first part.
static func _put_down(text: String, at: String) -> bool:
	var file := FileAccess.open(at, FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(text)
	file.close()
	return FileAccess.get_file_as_string(at) == text


func _folder() -> String:
	return path.get_basename() + "_kept"


## On a full phone, today matters more than the oldest kept day. The last two always stay.
func _make_room() -> bool:
	var days := kept().filter(func(f: String) -> bool: return f.get_file().begins_with("day_"))
	return days.size() > 2 and DirAccess.remove_absolute(days[-1]) == OK


func _keep_older(before: Dictionary, now: float) -> void:
	var at: Variant = before.get("saved_utc")
	if at is float and Clock.day_of(at) != Clock.day_of(now):
		_put_by("day_" + Clock.day_of(at), "day_", DAYS)
	if before.get("saved_by") is String and before.saved_by != build:
		_put_by("before_" + build.validate_filename(), "before_", BUILDS)


func _put_by(name: String, kind: String, most: int) -> void:
	DirAccess.make_dir_recursive_absolute(_folder())
	var to := "%s/%s.json" % [_folder(), name]
	if DirAccess.copy_absolute(path, to + ".part") == OK and FileAccess.get_file_as_string(to + ".part") == FileAccess.get_file_as_string(path):
		DirAccess.rename_absolute(to + ".part", to)
		_thin_out(kind, most)
	elif FileAccess.file_exists(to + ".part"):
		DirAccess.remove_absolute(to + ".part")


## Out of the way of the next save, and still there for a later build to make sense of.
func _set_aside(now: float) -> bool:
	DirAccess.make_dir_recursive_absolute(_folder())
	var at := int(now)
	while FileAccess.file_exists("%s/unread_%d.json" % [_folder(), at]):
		at += 1
	if DirAccess.rename_absolute(path, "%s/unread_%d.json" % [_folder(), at]) != OK:
		return false
	_thin_out("unread_", UNREAD)
	return true


func _thin_out(kind: String, most: int) -> void:
	for file in kept().filter(func(f: String) -> bool: return f.get_file().begins_with(kind)).slice(most):
		DirAccess.remove_absolute(file)
