extends Node2D


func _ready() -> void:
	Manager.add_sound(load("res://Sounds/Important/psych_-thats-the-wrong-number.mp3"), tree_exited, 0)
	$AnimationPlayer.play("Dance")

func _physics_process(delta: float) -> void:
	await get_tree().create_timer(0.1).timeout
	for body in $Area2D.get_overlapping_bodies():
		if (body.is_in_group("Entity") or body.is_in_group("Fortress")) and not body.is_in_group("Turret"):
			if body.HP > 0:
				body.add_to_group("Turret")
				var bullet = preload("res://Effects/Placedturret.tscn")
				var Bullet = bullet.instantiate()
				Bullet.position = Vector2(0,0)
				Bullet.top_level = false
				Bullet.player = body.player
				body.add_child(Bullet)
	get_tree().call_group("Mole","getturret")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
