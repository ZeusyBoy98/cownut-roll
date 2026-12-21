extends Button

var levelNumber = 1

func _ready() -> void:
	text = str(levelNumber)
	custom_minimum_size = Vector2(160, 160)
	disabled = true if levelNumber > Global.current + 1 else false
	pressed.connect(
		func():
			Global.loadLevel(levelNumber)
	)
