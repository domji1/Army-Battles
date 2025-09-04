extends Sprite2D

var player = 1

func _on_timer_timeout() -> void:
	if player == 1:
		get_parent().player = 2
	else:
		get_parent().player = 1
	queue_free()
