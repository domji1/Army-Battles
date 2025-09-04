extends Sprite2D

var player

func _ready() -> void:
	rotation_degrees = randi_range(1,360)
	$AnimationPlayer.play("Hit")
#	if player == 1:
#		modulate = Color(0.5,0,0)
#	else:
#		modulate = Color(0,0,0.5)
func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
