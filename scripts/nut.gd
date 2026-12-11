extends RigidBody2D

@onready var sprite = $Sprite2D
@onready var collider = $CollisionShape2D
@onready var ground = $RayCast2D

@onready var radius = collider.shape.radius
@onready var ray = ground.target_position.y

var currentScale = 1

func _physics_process(delta: float) -> void:
	ground.global_rotation = 0
	var grounded = ground.is_colliding()
	
	var dir = Input.get_axis("ui_left", "ui_right")
	var size = Input.get_axis("ui_down", "ui_up")
	
	if dir != 0:
		apply_torque(dir * 50000 * (currentScale * currentScale))
	
	if size != 0:
		currentScale = clamp(currentScale + size * delta, 0.5, 3.0)
		
		sprite.scale = Vector2(currentScale, currentScale)
		collider.shape.radius = radius * currentScale
		ground.target_position.y = ray * currentScale
	
	if Input.is_action_just_pressed("ui_accept") and grounded:
		apply_central_impulse(Vector2.UP * 1000)
	
	if Input.is_action_just_pressed("down") and not grounded:
		apply_central_impulse(Vector2.DOWN * 2500)
