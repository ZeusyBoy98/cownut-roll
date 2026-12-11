extends StaticBody2D

@onready var path = $Path2D
@onready var terrain= $Polygon2D
@onready var collider = $CollisionPolygon2D
@onready var line = $Line2D

func _ready() -> void:
	var curve = path.curve
	var polygon = curve.get_baked_points()
	terrain.polygon = polygon
	collider.polygon = polygon
	line.points = polygon
