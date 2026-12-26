extends Node2D

const SIZE := Vector2(480, 720)
const BASKET := Vector2(96, 28)
const BASKET_TOP := 640.0
const BASKET_SPEED := 460.0
const STAR_RADIUS := 16.0

var rules := Rules.new()
var save := SaveFile.new()
var star := Vector2.ZERO
var basket_x := SIZE.x / 2
var playing := false
var paused := false

@onready var score_label: Label = %Score
@onready var message: Label = %Message
@onready var start_button: Button = %Start
@onready var pause_button: Button = %Pause
@onready var sound_button: CheckButton = %Sound
@onready var catch_sound: AudioStreamPlayer = %CatchSound
@onready var miss_sound: AudioStreamPlayer = %MissSound


func _ready() -> void:
	save.load_file()
	sound_button.button_pressed = save.sound
	sound_button.toggled.connect(set_sound)
	start_button.pressed.connect(start_round)
	pause_button.pressed.connect(toggle_pause)
	drop_star()
	show_menu("Catch the falling stars.\nMove with the arrow keys, a controller or your finger.", "Start")


func _process(delta: float) -> void:
	if not playing:
		return
	# delta is the time since the last frame, so the speed is the same on every device.
	move_basket(basket_x + Input.get_axis("ui_left", "ui_right") * BASKET_SPEED * delta)
	star.y += rules.star_speed() * delta
	if star.y + STAR_RADIUS >= BASKET_TOP:
		if absf(star.x - basket_x) <= BASKET.x / 2 + STAR_RADIUS:
			rules.catch_star()
			play(catch_sound)
			drop_star()
		elif star.y > SIZE.y:
			rules.miss_star()
			play(miss_sound)
			drop_star()
	show_score()
	queue_redraw()
	if rules.is_over():
		end_round()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		toggle_pause()
	elif playing and (event is InputEventScreenDrag or event is InputEventScreenTouch or event is InputEventMouseMotion):
		move_basket(event.position.x)


# The game pauses by itself when the player goes to another window or app.
func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_APPLICATION_PAUSED:
		if playing:
			toggle_pause()


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, SIZE), Color("0f1d36"))
	draw_rect(Rect2(basket_x - BASKET.x / 2, BASKET_TOP, BASKET.x, BASKET.y), Color("478cbf"))
	var points := PackedVector2Array()
	for i in 10:
		var radius := STAR_RADIUS if i % 2 == 0 else STAR_RADIUS * 0.45
		points.append(star + Vector2.UP.rotated(i * TAU / 10) * radius)
	draw_colored_polygon(points, Color("ffdf5a"))


func start_round() -> void:
	if not paused:
		rules = Rules.new()
		basket_x = SIZE.x / 2
		drop_star()
	paused = false
	playing = true
	start_button.release_focus()
	message.hide()
	start_button.hide()
	sound_button.hide()
	pause_button.show()
	show_score()


func toggle_pause() -> void:
	if playing:
		paused = true
		show_menu("Paused", "Continue")
	elif paused:
		start_round()


func end_round() -> void:
	var record := save.offer_score(rules.score)
	show_menu("New record: %d!" % rules.score if record else "You caught %d.\nBest: %d" % [rules.score, save.best], "Play again")


func show_menu(text: String, button: String) -> void:
	playing = false
	message.text = text
	start_button.text = button
	message.show()
	start_button.show()
	sound_button.show()
	pause_button.hide()
	show_score()
	queue_redraw()
	start_button.grab_focus()


func show_score() -> void:
	score_label.text = "Score %d    Lives %d    Best %d" % [rules.score, rules.lives, save.best]


func move_basket(x: float) -> void:
	basket_x = clampf(x, BASKET.x / 2, SIZE.x - BASKET.x / 2)


func drop_star() -> void:
	star = Vector2(randf_range(STAR_RADIUS * 2, SIZE.x - STAR_RADIUS * 2), 80)


func set_sound(on: bool) -> void:
	save.sound = on
	save.save_file()


func play(sound: AudioStreamPlayer) -> void:
	if save.sound:
		sound.play()
