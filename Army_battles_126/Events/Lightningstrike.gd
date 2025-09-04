extends Area2D

func _ready() -> void:
	$AnimationPlayer.play("Spin")


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Entity"):
		body.HP -= 2


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
