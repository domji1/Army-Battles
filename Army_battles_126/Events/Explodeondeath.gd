extends Area2D
var player

func _ready() -> void:
	$AnimationPlayer.play("Boom")
	await get_tree().create_timer(0.05).timeout
	for body in get_overlapping_bodies():
		if body.get("player"):
			body.HP -= 2


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
