extends Panel

@onready var select = $Select
@onready var grid = $Select/MarginContainer/VBoxContainer/CenterContainer/GridContainer

@export var buttonScene: PackedScene

func _ready() -> void:
	if OS.has_feature("web"):
		$MarginContainer/VBoxContainer/Quit.hide()
	for level in range(1, Global.total + 1):
		var button = buttonScene.instantiate()
		button.levelNumber = level
		grid.add_child(button)
	$MarginContainer/VBoxContainer/Play.grab_focus()

func _on_play_pressed() -> void:
	Global.loadLevel(Global.unlocked)

func _on_select_pressed() -> void:
	select.show()
	grid.get_child(0).grab_focus()

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_back_pressed() -> void:
	select.hide()
	$MarginContainer/VBoxContainer/Select.grab_focus()

func _unhandled_input(event: InputEvent) -> void:
	if select.visible and event.is_action("ui_cancel"):
		_on_back_pressed()
