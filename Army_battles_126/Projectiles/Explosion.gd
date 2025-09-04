extends Area2D

var player = 1

func _ready() -> void:
	if global_rotation_degrees == 2:
		scale /= 1.5
	$AnimationPlayer.play("Explode")
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
	await get_tree().create_timer(0.05).timeout
	for body in get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				body.HP -= 2

func _on_timer_timeout() -> void:
	queue_free()
