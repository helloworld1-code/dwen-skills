# Keeps the best score and the sound setting in a small file.
class_name SaveFile
extends RefCounted

var path: String
var best := 0
var sound := true


func _init(where := "user://star_catcher.cfg") -> void:
	path = where


func load_file() -> void:
	var file := ConfigFile.new()
	if file.load(path) != OK:
		return  # No file yet, or a damaged one. Keep the values above.
	var saved_best: Variant = file.get_value("game", "best", 0)
	var saved_sound: Variant = file.get_value("game", "sound", true)
	if saved_best is int and saved_best >= 0:
		best = saved_best
	if saved_sound is bool:
		sound = saved_sound


func save_file() -> bool:
	var file := ConfigFile.new()
	file.set_value("game", "best", best)
	file.set_value("game", "sound", sound)
	return file.save(path) == OK


# Returns true when the score is a new record.
func offer_score(score: int) -> bool:
	if score <= best:
		return false
	best = score
	save_file()
	return true
