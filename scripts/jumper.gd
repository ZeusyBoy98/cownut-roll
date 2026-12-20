extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("nut"):
		body.apply_central_impulse(Vector2.UP * 2000)
