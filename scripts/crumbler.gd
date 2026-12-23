extends AnimatableBody2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("nut") or body.is_in_group("block"):
		Sfx.play("crumble")
		var start = position.x
		var tween = create_tween().set_loops().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
		tween.tween_property(self, "position:x", start + 5, 0.05)
		tween.tween_property(self, "position:x", start, 0.05)
		
		await get_tree().create_timer(0.5, false).timeout
		
		queue_free()
