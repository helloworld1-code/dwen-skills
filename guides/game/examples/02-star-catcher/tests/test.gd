# Run it with: godot --headless --path . --script res://tests/test.gd
extends SceneTree

const TEST_FILE := "user://test_star_catcher.cfg"

var failed := false


func _initialize() -> void:
	run.call_deferred()


func run() -> void:
	test_rules()
	test_save_file()
	await test_game()
	DirAccess.remove_absolute(TEST_FILE)
	print("All tests passed." if not failed else "Some tests failed.")
	quit(1 if failed else 0)


func test_rules() -> void:
	var rules := Rules.new()
	var slow := rules.star_speed()
	rules.catch_star()
	check(rules.score == 1 and rules.star_speed() > slow, "a catch gives a point and more speed")
	rules.score = 1000
	check(rules.star_speed() == Rules.TOP_SPEED, "the speed has a limit")
	for miss in 5:
		rules.miss_star()
	check(rules.is_over() and rules.lives == 0, "the round ends after three misses")
	rules.catch_star()
	check(rules.score == 1000, "no points after the end")


func test_save_file() -> void:
	DirAccess.remove_absolute(TEST_FILE)
	var save := SaveFile.new(TEST_FILE)
	save.load_file()
	check(save.best == 0 and save.sound, "starts without a file")
	save.sound = false
	check(save.offer_score(7) and not save.offer_score(7), "only a higher score is a record")
	var again := SaveFile.new(TEST_FILE)
	again.load_file()
	check(again.best == 7 and not again.sound, "keeps the record and the setting")
	write("[game]\nbest=\"lots\"\nsound=3\n")
	var wrong := SaveFile.new(TEST_FILE)
	wrong.load_file()
	check(wrong.best == 0 and wrong.sound, "ignores values of the wrong kind")


func test_game() -> void:
	var game: Node2D = load("res://main.tscn").instantiate()
	game.save = SaveFile.new(TEST_FILE)
	DirAccess.remove_absolute(TEST_FILE)
	root.add_child(game)
	await process_frame
	check(not game.playing and game.start_button.has_focus(), "waits at the start, with the button in focus")
	game.start_button.pressed.emit()
	game.star = Vector2(game.basket_x, game.BASKET_TOP)
	await process_frame
	await process_frame
	check(game.rules.score == 1, "the basket catches a star")
	game.toggle_pause()
	var height: float = game.star.y
	await process_frame
	await process_frame
	check(not game.playing and game.star.y == height, "nothing moves during a pause")
	game.toggle_pause()
	check(game.playing and game.rules.score == 1, "the score is still there after a pause")
	game.move_basket(-500)
	check(game.basket_x == game.BASKET.x / 2, "the basket stays on the screen")
	for miss in 3:
		game.star = Vector2(game.SIZE.x - 20, game.SIZE.y + 1)
		await process_frame
		await process_frame
	check(not game.playing and game.save.best == 1, "the round ends and the record is saved")
	game.start_button.pressed.emit()
	check(game.playing and game.rules.score == 0 and game.rules.lives == 3, "a new round starts from zero")
	await create_timer(0.5).timeout  # Lets the last sound finish.
	game.queue_free()
	await process_frame


func write(text: String) -> void:
	var file := FileAccess.open(TEST_FILE, FileAccess.WRITE)
	file.store_string(text)
	file.close()


func check(passed: bool, what: String) -> void:
	print("PASS  " if passed else "FAIL  ", what)
	if not passed:
		failed = true
