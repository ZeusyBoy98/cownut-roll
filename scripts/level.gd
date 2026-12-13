extends Node2D
@onready var nut = $Nut
@onready var barrier = $Barrier


func _ready() -> void:
	RenderingServer.set_default_clear_color(Color("9ce9ff"))

func _process(_delta: float) -> void:
	barrier.position.y = nut.position.y
