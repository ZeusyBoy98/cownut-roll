extends Node

const LEVELS = "res://levels/level"
const SAVE = "user://save.cfg"

var total = Array(DirAccess.get_files_at("res://levels")).filter(
	func(f): 
		return f.trim_suffix(".remap").ends_with(".tscn")
).size()
var unlocked = 1
var current = 0

func _ready() -> void:
	
	var file = ConfigFile.new()
	if file.load(SAVE) == OK:
		unlocked = min(file.get_value("progress", "unlocked", 1), total)

func save():
	var file = ConfigFile.new()
	file.set_value("progress", "unlocked", unlocked)
	file.save(SAVE)

func next():
	current += 1
	unlocked = min(max(unlocked, current + 1), total)
	save()
	if current < total:
		loadLevel(current + 1)
	else:
		get_tree().change_scene_to_file.call_deferred("res://scenes/win.tscn")

func loadLevel(number: int):
	current = number - 1
	get_tree().change_scene_to_file.call_deferred(LEVELS + str(number) + ".tscn")
