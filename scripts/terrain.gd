@tool
extends StaticBody2D

@onready var path = $Path2D

var watchedCurve: Curve2D
var watchedTransform: Transform2D

func _ready() -> void:
	if path.curve == null:
		path.curve = Curve2D.new()
	path.curve.bake_interval = 20
	if not path.curve.changed.is_connected(_rebuild):
		path.curve.changed.connect(_rebuild)
	_watch()
	_rebuild()

func _process(_delta: float) -> void:
	if Engine.is_editor_hint() and (path.curve != watchedCurve or path.transform != watchedTransform):
		_watch()
		_rebuild()

func _rebuild() -> void:
	if path.curve == null:
		return
	var top = path.transform * path.curve.get_baked_points()
	if top.size() < 2:
		$Line2D.points = PackedVector2Array()
		$Polygon2D.polygon = PackedVector2Array()
		$CollisionPolygon2D.polygon = PackedVector2Array()
		return
	$Line2D.points = top
	
	var half = $Line2D.width / 2
	var side = 1 if top[top.size() - 1].x > top[0].x else -1
	var surface = PackedVector2Array()
	for i in top.size():
		var before = top[max(i - 1, 0)]
		var after = top[min(i + 1, top.size() - 1)]
		surface.append(top[i] + (after - before).orthogonal().normalized() * side * half)
	surface = _remove_loops(surface)
	surface = _simplify(surface, 0.5)
	surface = _remove_loops(surface)
	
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

func _remove_loops(points: PackedVector2Array) -> PackedVector2Array:
	var result = points.duplicate()
	var i = 0
	while i < result.size() - 3:
		var cut = false
		for j in range(i + 2, min(i + 16, result.size() - 1)):
			var hit = Geometry2D.segment_intersects_segment(result[i], result[i + 1], result[j], result[j + 1])
			if hit != null:
				var fixed = result.slice(0, i + 1)
				fixed.append(hit)
				fixed.append_array(result.slice(j + 1))
				result = fixed
				cut = true
				break
		if not cut:
			i += 1
	return result

func _watch():
	if path.curve == null:
		path.curve = Curve2D.new()
	if watchedCurve and watchedCurve.changed.is_connected(_rebuild):
		watchedCurve.changed.disconnect(_rebuild)
	watchedCurve = path.curve
	watchedTransform = path.transform
	if watchedCurve.bake_interval != 20:
		watchedCurve.bake_interval = 20
	if not watchedCurve.changed.is_connected(_rebuild):
		watchedCurve.changed.connect(_rebuild)
