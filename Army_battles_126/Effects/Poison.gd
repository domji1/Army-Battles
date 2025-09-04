extends Sprite2D
var hits = 0

func _on_timer_timeout() -> void:
	get_parent().HP -= 1
	hits += 1
	$Timer.start()
	if hits == 4:
		queue_free()
