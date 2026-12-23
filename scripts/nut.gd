extends RigidBody2D

@onready var sprite = $Sprite2D
@onready var collider = $CollisionShape2D

@onready var radius = collider.shape.radius
@onready var spriteScale = sprite.scale

@export var jumpHeights = 1.5

var currentScale = 1.0
var smashCooldown = false

var groundTimer = 0

func _ready() -> void:
	contact_monitor = true
	max_contacts_reported = 4

func _physics_process(delta: float) -> void:
	if _touching_ground():
		groundTimer = 0.1
	else:
		groundTimer = max(groundTimer - delta, 0)
	var grounded = groundTimer > 0
	
	var dir = Input.get_axis("ui_left", "ui_right")
	var size = Input.get_axis("ui_down", "ui_up")
	
	if dir != 0:
		apply_torque(dir * 80000 * currentScale)
		if not grounded and not _wall(dir):
			apply_central_force(Vector2(dir * 500, 0))
	
	if size != 0:
		currentScale = clamp(currentScale + size * delta, 0.5, 3.0)
		
		sprite.scale = spriteScale * currentScale
		collider.shape.radius = radius * currentScale
	
	if Input.is_action_just_pressed("ui_accept") and grounded:
		var gravity = ProjectSettings.get_setting("physics/2d/default_gravity") * gravity_scale
		var height = jumpHeights * (radius * 2) * currentScale
		apply_central_impulse(Vector2.UP * mass * sqrt(2 * gravity * height))
		Sfx.play("jump")
		groundTimer = 0
	
	if Input.is_action_just_pressed("down") and not grounded and not smashCooldown:
		smashCooldown = true
		apply_central_impulse(Vector2.DOWN * 2500)
		Sfx.play("smash")
	
	if grounded:
		smashCooldown = false

func _touching_ground() -> bool:
	var state = PhysicsServer2D.body_get_direct_state(get_rid())
	for i in state.get_contact_count():
		if state.get_contact_local_normal(i).y < -0.5:
			return true
	return false

func _wall(dir: float) -> bool:
	var state = PhysicsServer2D.body_get_direct_state(get_rid())
	for i in state.get_contact_count():
		if state.get_contact_local_normal(i).x * dir < -0.5:
			return true
	return false
