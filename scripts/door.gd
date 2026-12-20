extends AnimatableBody2D

@export var open = false
@export var speed = 0.5
@export var reverse = false
@export_enum("UP", "DOWN", "LEFT", "RIGHT") var direction: String = "UP"
@export_enum("slide", "rotate") var type: String = "slide"

var closedPosition: Vector2
var closedRotation: float
var tween: Tween

func _ready() -> void:
	closedPosition = position
	closedRotation = rotation_degrees
	if open:
		transform = Transform2D(deg_to_rad(_target_rotation()), _target_position())

func toggle() -> void:
	open = not open
	if tween:
		tween.kill()
	tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	if type == "rotate":
		tween.tween_property(self, "rotation_degrees", _target_rotation(), speed)
	elif type == "slide":
		tween.tween_property(self, "position", _target_position(), speed)

func _target_position() -> Vector2:
	if type == "slide" and open:
		var chosen = Vector2.UP
		match direction:
			"UP": chosen = Vector2.UP
			"DOWN":  chosen = Vector2.DOWN
			"LEFT": chosen = Vector2.LEFT
			"RIGHT": chosen = Vector2.RIGHT
		return closedPosition + chosen * 256
	return closedPosition

func _target_rotation() -> float:
	if type == "rotate" and open:
		return closedRotation + (-90 if reverse else 90)
	return closedRotation
