extends Area2D
signal reached

@onready var sprite = $Sprite2D
@onready var barrier = $Barrier
@onready var nut = $"../Nut"

var base = 0
var movement = 0

func _ready() -> void:
	body_entered.connect(
		func(body):
			if body.is_in_group("nut"):
				reached.emit()
	)
	
	base = sprite.position.y

func _process(delta: float) -> void:
	movement += delta * 4
	sprite.position.y = base + sin(movement) * 32
	
	barrier.position.y = nut.position.y
