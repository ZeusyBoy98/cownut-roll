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
	if path.curve == null:
		return
	var top = path.transform * path.curve.get_baked_points()
	if top.size() < 2:
		return
	$Line2D.points = top
	
	var half = $Line2D.width / 2
	var side = 1 if top[top.size() - 1].x > top[0].x else -1
	var surface = PackedVector2Array()
	for i in top.size():
		var before = top[max(i - 1, 0)]
		var after = top[min(i + 1, top.size() - 1)]
		surface.append(top[i] + (after - before).orthogonal().normalized() * side * half)
	surface = _simplify(surface, 0.5)
	
	var bottom = surface[0].y
	for point in surface:
		bottom = max(bottom, point.y)
	bottom += 1000
	
	var polygon = surface.duplicate()
	polygon.append(Vector2(surface[surface.size() - 1].x, bottom))
	polygon.append(Vector2(surface[0].x, bottom))
	$Polygon2D.polygon = polygon
	$CollisionPolygon2D.polygon = polygon

func _simplify(points: PackedVector2Array, tolerance: float) -> PackedVector2Array:
	var keep = []
	keep.resize(points.size())
	keep.fill(false)
	keep[0] = true
	keep[points.size() - 1] = true
	var stack = [[0, points.size() - 1]]
	while not stack.is_empty():
		var span = stack.pop_back()
		var furthest = 0.0
		var index = -1
		for i in range(span[0] + 1, span[1]):
			var closest = Geometry2D.get_closest_point_to_segment(points[i], points[span[0]], points[span[1]])
			var distance = points[i].distance_to(closest)
			if distance > furthest:
				furthest = distance
				index = i
		if furthest > tolerance:
			keep[index] = true
			stack.append([span[0], index])
			stack.append([index, span[1]])
	var result = PackedVector2Array()
	for i in points.size():
		if keep[i]:
			result.append(points[i])
	return result
