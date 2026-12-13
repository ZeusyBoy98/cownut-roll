extends Node2D
@onready var nut = $Nut
@onready var barrier = $Barrier
@onready var start = $Start

func _ready() -> void:
	RenderingServer.set_default_clear_color(Color("9ce9ff"))
	# nut.global_position = start.global_position

func _process(_delta: float) -> void:
	barrier.position.y = nut.position.y
