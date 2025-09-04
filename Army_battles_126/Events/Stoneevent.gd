extends Node2D

var amountofunits = 0

func _ready() -> void:
	Manager.add_sound(load("res://Sounds/The Cream of The top/ack.mp3"), tree_exited, 0)
	$AnimationPlayer.play("Dance")
	await get_tree().create_timer(1).timeout
	for i in 30:
		await get_tree().create_timer(0.2).timeout
		if i % 2 == 0:
			Manager.spawn("res://Entities/Sandbag.tscn",Vector2(randf_range(Manager.center - 498 * Manager.gamescale,Manager.center + 498 * Manager.gamescale), randf_range(336.5 * Manager.gamescale -243.5*Manager.gamescale,336.5 * Manager.gamescale +243.5*Manager.gamescale)),rotation_degrees,1)
		else:
			Manager.spawn("res://Entities/Sandbag.tscn",Vector2(randf_range(Manager.center - 498 * Manager.gamescale,Manager.center + 498 * Manager.gamescale), randf_range(336.5 * Manager.gamescale -243.5*Manager.gamescale,336.5 * Manager.gamescale +243.5*Manager.gamescale)),rotation_degrees,2)


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
