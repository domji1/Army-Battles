extends Node2D


func _on_timer_timeout() -> void:
	var bullet = preload("res://Maps/Mapelements/Powerupbox.tscn")
	var Bullet = bullet.instantiate()
	Bullet.global_position = Vector2(randf_range((581-20)*Manager.gamescale,(581+20)*Manager.gamescale),randf_range((327-200)*Manager.gamescale,(327+200)*Manager.gamescale))
	Bullet.global_rotation = global_rotation
	Bullet.top_level = true
	get_parent().add_child(Bullet)
	$Timer.start(randi_range(2,13))
