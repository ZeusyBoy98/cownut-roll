extends Area2D

var floating = []

func _physics_process(_delta: float) -> void:
	for body in floating:
		if body.is_in_group("nut"):
			body.apply_central_force((Vector2.UP * body.currentScale * 1000) if body.currentScale > 1.0 else (Vector2.UP * body.currentScale * body.currentScale * 1000))
		else:
			body.apply_central_force(Vector2.UP * 1000)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("nut") or body.is_in_group("block"):
		floating.append(body)
	if body.is_in_group("nut"):
		Sfx.play("splash")

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("nut") or body.is_in_group("block"):
		floating.erase(body)
