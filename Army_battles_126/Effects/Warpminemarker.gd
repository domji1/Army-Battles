extends Sprite2D

var player = 1
var HP = 60

func _ready() -> void:
	$Timer.start(HP)
	$Label.text = str(round($Timer.time_left))
	if player == 1:
		modulate = Color(1,0,0,0.5)
	else:
		modulate = Color(0,0,1,0.5)



func _on_timer_timeout() -> void:
	queue_free()


func _on_timer_2_timeout() -> void:
	$Label.text = str(round($Timer.time_left))
