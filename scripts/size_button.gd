extends Area2D

@export var targets: Array[Node] = []
@export var weight = 2.0

var pressed = false

func _physics_process(_delta: float) -> void:
	var heavy = false
	for body in get_overlapping_bodies():
		if body.is_in_group("nut") and body.currentScale >= weight:
			heavy = true
			break
	if heavy != pressed:
		pressed = heavy
		for target in targets:
			if target.has_method("toggle"):
				target.toggle()
