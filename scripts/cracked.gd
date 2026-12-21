extends RigidBody2D

var broken = false

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if not broken:
		for i in state.get_contact_count():
			var collider = state.get_contact_collider_object(i)
			if collider and collider.is_in_group("nut") and state.get_contact_impulse(i).length() > 2000.0:
				_break()
				break

func _break():
	await get_tree().create_timer(0.05, false).timeout
	queue_free()
