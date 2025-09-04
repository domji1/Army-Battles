extends Node2D

var player = 1

func _ready() -> void:
	for child in get_children():
		if child.get("player"):
			child.top_level = true
			child.player = player
			child.global_rotation_degrees += global_rotation_degrees
			child.global_position = global_position


func _on_timer_timeout() -> void:
	queue_free()
