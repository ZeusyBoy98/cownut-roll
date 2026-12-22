extends Node

var levels = "res://levels/level"
var total = Array(DirAccess.get_files_at("res://levels")).filter(
	func(f): 
		return f.trim_suffix(".remap").ends_with(".tscn")
).size()
var unlocked = 1
var current = 0

func next():
	current += 1
	unlocked = max(unlocked, current + 1)
	if current < total:
		loadLevel(current + 1)
	else:
		get_tree().change_scene.to_file.call_deferred("res://scenes/win.tscn")

func loadLevel(number: int):
	current = number - 1
	get_tree().change_scene_to_file.call_deferred(levels + str(number) + ".tscn")
