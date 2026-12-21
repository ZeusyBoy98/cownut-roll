extends Node

var levels = "res://levels/level"
var total = DirAccess.get_files_at("res://levels").size()
var current = 0

func next():
	current += 1
	if current < total:
		get_tree().change_scene_to_file.call_deferred(levels + str(current + 1) + ".tscn")
	else:
		print("you win")
