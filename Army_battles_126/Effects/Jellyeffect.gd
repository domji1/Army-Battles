extends Sprite2D

func _physics_process(delta: float) -> void:
	rotation_degrees += 180 * delta

func _on_timer_timeout() -> void:
	get_parent().speed *= 1.6
	queue_free()
