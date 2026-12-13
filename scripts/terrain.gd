@tool
extends StaticBody2D

@onready var path = $Path2D

func _ready() -> void:
	if path.curve == null:
		path.curve = Curve2D.new()
	path.curve.bake_interval = 20
	if not path.curve.changed.is_connected(_rebuild):
		path.curve.changed.connect(_rebuild)
	_rebuild()

func _rebuild() -> void:
	var top = path.transform * path.curve.get_baked_points()
	if top.size() < 2:
		return
	$Line2D.points = top
	
	var bottom = top[0].y
	for point in top:
		bottom = max(bottom, point.y)
	bottom += 1000
	
	var polygon = top.duplicate()
	polygon.append(Vector2(top[top.size() - 1].x, bottom))
	polygon.append(Vector2(top[0].x, bottom))
	$Polygon2D.polygon = polygon
	$CollisionPolygon2D.polygon = polygon
