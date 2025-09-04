extends Line2D

@export var MaxLineLength = 50
var stop = false

# Called when the node enters the scene tree for the first time.
func _ready():
	top_level = true

func _process(delta):
	if stop == false:
		add_point(get_parent().global_position)
		if len(points) > MaxLineLength:
			remove_point(0)
	else:
		remove_point(0)
