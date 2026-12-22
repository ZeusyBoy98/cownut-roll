extends Panel

func _on_restart_pressed() -> void:
	Global.loadLevel(1)

func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file.call_deferred("res://scenes/main.tscn")
