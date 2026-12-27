class_name Clock
extends RefCounted
## The only place that asks what time it is. In a test the clock starts when the test says and goes on with the frames, so
## that the same test always goes the same way. Times are seconds since 1970, UTC.

const TEST_RATE := 60.0  ## Frames a second in tests. scripts/test.py has the same number.

static var _test_start := OS.get_environment("TEST_CLOCK").to_float()
static var skipped := 0.0  ## For tests and automatic players that jump ahead.


static func now() -> float:
	if _test_start != 0.0:
		return _test_start + Engine.get_process_frames() / TEST_RATE + skipped
	return Time.get_unix_time_from_system() + skipped


## The day as 2027-01-31, in the phone's own time zone.
static func day_of(at: float) -> String:
	var here := Time.get_unix_time_from_datetime_string(Time.get_datetime_string_from_system())
	var zone := snappedf(here - Time.get_unix_time_from_system(), 900.0)
	return Time.get_date_string_from_unix_time(int(at + zone))
