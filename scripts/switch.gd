extends Area2D
signal toggled

@export var targets: Array[Node] = []
@export var single: bool = false

var used = false
var inRange = false

func _ready() -> void:
	body_entered.connect(
		func(body):
			if body.is_in_group("nut"):
				inRange = true
	)
	
	body_exited.connect(
		func(body):
			if body.is_in_group("nut"):
				inRange = false
	)

func _unhandled_input(event: InputEvent) -> void:
	if inRange and event.is_action_pressed("interact"):
		if not used or not single:
			used = true
			$Sprite2D.flip_h = not $Sprite2D.flip_h
			Sfx.play("clicl")
			toggled.emit()
			for target in targets:
				if target.has_method("toggle"):
					target.toggle()
