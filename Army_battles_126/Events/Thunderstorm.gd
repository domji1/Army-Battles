extends Node2D

var amountofunits = 0

func _ready() -> void:
	Manager.add_sound(load("res://Sounds/Important/00002a5b.mp3"), tree_exited, 0)
	$AnimationPlayer.play("Dance")
	await get_tree().create_timer(1).timeout
	for i in 12:
		await get_tree().create_timer(0.5).timeout
		for body in $Area2D.get_overlapping_bodies():
			if body.is_in_group("Entity"):
				amountofunits += 1
		for body in $Area2D.get_overlapping_bodies():
			if body.is_in_group("Entity"):
				if randi_range(1,amountofunits) == 1 and amountofunits > -1:
					amountofunits = -1
					strike(body.global_position)
				amountofunits -= 1
		amountofunits = 0

func strike(position):
	var bullet = preload("res://Events/Lightningstrike.tscn")
	var Bullet = bullet.instantiate()
	Bullet.global_position = position
	Bullet.global_rotation = global_rotation
	Bullet.top_level = true
	get_parent().add_child(Bullet)


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
