extends Button

var levelNumber = 1

func _ready() -> void:
	text = str(levelNumber)
	$Best.text = Global.timeDisplay(Global.times[levelNumber]) if Global.times.has(levelNumber) else ""
	custom_minimum_size = Vector2(160, 160)
	disabled = levelNumber > Global.unlocked
	pressed.connect(
		func():
			Global.loadLevel(levelNumber)
	)
