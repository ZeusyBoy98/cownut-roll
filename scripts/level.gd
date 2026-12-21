extends Node2D
@onready var nut = $Nut
@onready var barrier = $Barrier
@onready var endBarrier = $Carrot/Barrier
@onready var start = $Start
@onready var carrot = $Carrot

func _ready() -> void:
	RenderingServer.set_default_clear_color(Color("9ce9ff"))
	nut.global_position = start.global_position
	carrot.reached.connect(Global.next)

func _process(_delta: float) -> void:
	barrier.global_position.y = nut.global_position.y
	if carrot.barrierEnabled:
		endBarrier.global_position.y = nut.global_position.y
	
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene.call_deferred()
