extends Sprite2D

func _physics_process(delta: float) -> void:
	if not get_parent().is_in_group("Webbed"):
		get_parent().speed *= 100000000000.0
		queue_free()

func _on_timer_timeout() -> void:
	get_parent().HP -= 1
	$Timer.start(3)
