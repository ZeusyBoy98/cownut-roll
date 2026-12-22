extends AnimatableBody2D

@export var distance = 1024.0
@export var speed = 5.0

func _ready() -> void:
	var start = position.x
	var tween = create_tween().set_loops().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	
	tween.tween_property(self, "position:x", start + distance, speed)
	tween.tween_property(self, "position:x", start, speed)
