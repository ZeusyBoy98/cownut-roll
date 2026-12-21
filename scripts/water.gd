extends Area2D

@onready var nut = $"../../Nut"

var floating = false

func _physics_process(_delta: float) -> void:
	if floating:
		nut.apply_central_force((Vector2.UP * nut.currentScale * 1000) if nut.currentScale > 1.0 else (Vector2.UP * nut.currentScale * nut.currentScale * 1000))

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("nut"):
		floating = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("nut"):
		floating = false
