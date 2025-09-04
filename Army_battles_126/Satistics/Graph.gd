extends Panel
class_name Graph

@export var title: String = "Title"
@export var x_axis_title: String = "X Title"
@export var y_axis_title: String = "Y Title"

var graph_size: Vector2

var x_range := Vector2.ZERO
var y_range := Vector2.ZERO

func _ready() -> void:
	graph_size = $GraphArea.size
	$Title.text = title
	$XAxis.text = x_axis_title
	$YAxis.text = y_axis_title

func update(data: Array, custom_x_range: Vector2 = Vector2.ZERO, custom_y_range: Vector2 = Vector2.ZERO, color := Color(0, 1, 0.291), hide_average := false, hide_trend_line := false) -> void:
	for i in $GraphArea/Lines.get_children():
		i.queue_free()
	
	for i in $Keys.get_children():
		i.queue_free()
	
	$GraphArea/TrendLine.clear_points()
	var x_data := []
	var y_data := []
	
	for point in data:
		x_data.append(point[0])
		y_data.append(point[1])
	
	if custom_x_range == Vector2.ZERO:
		custom_x_range = Vector2(x_data.min(), x_data.max())
		
	if custom_y_range == Vector2.ZERO:
		custom_y_range = Vector2(y_data.min(), y_data.max())
	
	$XMin.text = str(custom_x_range.x)
	$XMax.text = str(custom_x_range.y)
	
	$YMin.text = str(custom_y_range.x)
	$YMid.text = str((custom_y_range.x + custom_y_range.y) / 2.0)
	$YMax.text = str(custom_y_range.y)
		
	x_range = custom_x_range
	y_range = custom_y_range
	
	add_line(data, color)
	
	var avg: float
	
	for i in y_data:
		avg += i
	
	avg /= y_data.size()
	
	avg = snapped(avg, 0.1)
	
	$GraphArea/AverageLine.position.y = (graph_size.y * (float(avg - custom_y_range.x) / float(custom_y_range.x - custom_y_range.y))) + graph_size.y
	$GraphArea/AverageLine/AverageAmount.text = str(avg)
	
	if hide_average:
		$GraphArea/AverageLine.hide()
	

	
	var trendline: Dictionary = calculate_trendline(data)
	
	if trendline != {"m": 0, "b": 0}:
		$GraphArea/TrendLine.add_point(Vector2(0, (graph_size.y * (float(get_y_from_formula(custom_x_range.x, trendline) - custom_y_range.x) / float(custom_y_range.x - custom_y_range.y))) + graph_size.y))
		$GraphArea/TrendLine.add_point(Vector2(graph_size.x, (graph_size.y * (float(get_y_from_formula(custom_x_range.y, trendline) - custom_y_range.x) / float(custom_y_range.x - custom_y_range.y))) + graph_size.y))
	
	if hide_trend_line:
		$GraphArea/TrendLine.hide()
		
	else:
		var btn := Button.new()
		btn.custom_minimum_size = Vector2(18, 18)
		btn.focus_mode = Control.FOCUS_NONE
		var mat = StyleBoxFlat.new()
		mat.bg_color = Color(1, 0.781, 0)
		btn.add_theme_stylebox_override("normal", mat)
		btn.add_theme_stylebox_override("focus", mat)
		btn.add_theme_stylebox_override("hover", mat)
		btn.add_theme_stylebox_override("pressed", mat)
		$Keys.add_child(btn)

		
		btn.pressed.connect(
			func():
				$GraphArea/TrendLine.visible = !$GraphArea/TrendLine.visible
		)
	
		if OS.get_processor_name() == "Apple M3 Pro":
			$GraphArea/TrendLine.hide()
	
func add_line(data: Array, color := Color(0, 1, 0.291), hidden := false) -> void:
	var line = Line2D.new()
	line.width = 1
	line.default_color = color
	$GraphArea/Lines.add_child(line)
	
	if hidden:
		line.hide()
	
	if OS.get_processor_name() != "Apple M3 Pro":
		line.show()
	
	var x_data := []
	var y_data := []
	
	for point in data:
		x_data.append(point[0])
		y_data.append(point[1])
	
	for element in data:
		var pos = Vector2(
				graph_size.x * (float(element[0] - x_range.x) / float(x_range.y - x_range.x)),
				(graph_size.y * (float(element[1] - y_range.x) / float(y_range.x - y_range.y))) + graph_size.y
			)
			
		line.add_point(pos)
	
	var btn := Button.new()
	#btn.modulate = color
	btn.custom_minimum_size = Vector2(18, 18)
	btn.focus_mode = Control.FOCUS_NONE
	var mat = StyleBoxFlat.new()
	mat.bg_color = color
	btn.add_theme_stylebox_override("normal", mat)
	btn.add_theme_stylebox_override("focus", mat)
	btn.add_theme_stylebox_override("hover", mat)
	btn.add_theme_stylebox_override("pressed", mat)
	$Keys.add_child(btn)
	
	btn.pressed.connect(
		func():
			line.visible = !line.visible
	)

static func calculate_trendline(points: Array) -> Dictionary:
	var n: int = points.size()
	if n < 2:
		return {"m": 0, "b": 0}

	var sum_x: float = 0.0
	var sum_y: float = 0.0
	var sum_xy: float = 0.0
	var sum_x2: float = 0.0

	for point in points:
		var x: float = point[0]
		var y: float = point[1]
		sum_x += x
		sum_y += y
		sum_xy += x * y
		sum_x2 += x * x

	var denominator: float = n * sum_x2 - sum_x * sum_x
	if denominator == 0:
		return {"m": 0, "b": 0}

	var m: float = (n * sum_xy - sum_x * sum_y) / denominator
	var b: float = (sum_y - m * sum_x) / n

	return {"m": m, "b": b}

func get_y_from_formula(x: float, formula: Dictionary) -> float:
	return (float(x) * formula["m"]) + formula["b"]
