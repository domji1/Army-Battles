extends Node2D

var player = 1

func _ready() -> void:
	if player == 1:
		$Sprite2D.modulate = Color(1, 0, 0)
	else:
		$Sprite2D.modulate = Color(0, 0, 1)
	$AnimationPlayer.play("Spin")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
