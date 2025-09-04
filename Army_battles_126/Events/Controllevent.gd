extends Node2D


func _ready() -> void:
	Manager.add_sound(load("res://Sounds/The Cream of The top/habicht-habicht-hat-zwei-h.mp3"), tree_exited, 0)
	$AnimationPlayer.play("Dance")
	await get_tree().create_timer(0.1).timeout
	for body in $Area2D.get_overlapping_bodies():
		if body.is_in_group("Entity") and not body.is_in_group("Cursed"):
			body.add_to_group("Cursed")
			var bullet = preload("res://Effects/Cursed.tscn")
			var Bullet = bullet.instantiate()
			Bullet.position = Vector2(0,0)
			Bullet.top_level = false
			body.add_child(Bullet)
	get_tree().call_group("Mole","getcontrolled")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
