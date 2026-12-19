extends Area2D
signal pressed

@export var targets: Array[Node] = []

func _ready() -> void:
	body_entered.connect(
		func(body):
			if body.is_in_group("nut") or body.is_in_group("block"):
				pressed.emit()
				for target in targets:
					if target.has_method("toggle"):
						target.toggle()
	)
	body_exited.connect(
		func(body):
			if body.is_in_group("nut") or body.is_in_group("block"):
				pressed.emit()
				for target in targets:
					if target.has_method("toggle"):
						target.toggle()
	)
