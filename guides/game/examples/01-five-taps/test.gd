# Run it with: godot --headless --path . --script res://test.gd
extends SceneTree

var failed := false


func _initialize() -> void:
	run.call_deferred()


func run() -> void:
	var game: Button = load("res://main.tscn").instantiate()
	root.add_child(game)
	check(game.text == "Tap five times", "starts with the instruction")
	for tap in range(1, 5):
		game.pressed.emit()
		check(game.text == "%d of 5" % tap, "counts tap %d" % tap)
	OS.delay_msec(100)  # Waits a real tenth of a second.
	game.pressed.emit()
	check(game.text.begins_with("Five taps in "), "shows the result")
	check(game.text.split(" ")[3].to_int() >= 90, "measures the time")
	game.pressed.emit()
	check(game.text == "1 of 5", "starts a new round")
	quit(1 if failed else 0)


func check(passed: bool, what: String) -> void:
	print("PASS  " if passed else "FAIL  ", what)
	if not passed:
		failed = true
