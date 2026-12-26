# The rules of the game. Nothing here draws or listens, so it is easy to test.
class_name Rules
extends RefCounted

const START_LIVES := 3
const START_SPEED := 180.0
const TOP_SPEED := 520.0

var score := 0
var lives := START_LIVES


func catch_star() -> void:
	if not is_over():
		score += 1


func miss_star() -> void:
	lives = maxi(lives - 1, 0)


func is_over() -> bool:
	return lives == 0


# Stars fall faster as the score grows, up to a limit.
func star_speed() -> float:
	return minf(START_SPEED + score * 12.0, TOP_SPEED)
