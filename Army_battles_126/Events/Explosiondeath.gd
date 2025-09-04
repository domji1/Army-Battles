extends Node2D

func _ready() -> void:
	Manager.add_sound(load("res://Sounds/Important/mc-hammer-u-cant-touch-this_Jl5Q7Hq.mp3"), tree_exited, 4)
	$AnimationPlayer.play("Dance")
	Manager.currentevent = 1

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	Manager.currentevent = 0
	queue_free()
