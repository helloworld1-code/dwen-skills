extends Button

const TAPS_NEEDED := 5

var taps := 0
var started_at := 0


func _ready() -> void:
	pressed.connect(count_tap)
	grab_focus()  # Now the space bar and a controller work too.


func count_tap() -> void:
	if taps == 0:
		started_at = Time.get_ticks_msec()  # The first tap starts the clock.
	taps += 1
	if taps < TAPS_NEEDED:
		text = "%d of %d" % [taps, TAPS_NEEDED]
	else:
		var time := Time.get_ticks_msec() - started_at
		text = "Five taps in %d ms. Tap to play again." % time
		taps = 0
