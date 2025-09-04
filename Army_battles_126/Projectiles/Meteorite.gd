extends Area2D

var player = 1

func _ready() -> void:
	$AnimationPlayer.play("Explode")
	if player == 1:
		modulate = Color(1, 0.5, 0.5)
	if player == 2:
		modulate = Color(0.5, 0.5, 1)
	await get_tree().create_timer(1).timeout
	for body in get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				body.HP -= 2

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
