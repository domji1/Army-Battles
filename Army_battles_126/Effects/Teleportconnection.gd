extends Line2D

var point1 = Vector2(0,0)
var point2 = Vector2(0,0)
var player = 0

func _ready() -> void:
	if player == 1:
		modulate = Color(1,0,0,0.75)
	else:
		modulate = Color(0,0,1,0.75)
	add_point(point1)
	add_point(point2)
	$AnimationPlayer.play("Fade")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
