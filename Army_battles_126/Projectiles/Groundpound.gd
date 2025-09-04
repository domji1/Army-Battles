extends Area2D

var player = 1

func _ready() -> void:
	$AnimationPlayer.play("Explode")
	await get_tree().create_timer(0.2).timeout
	for body in get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				body.HP -= 1

func _on_timer_timeout() -> void:
	queue_free()
