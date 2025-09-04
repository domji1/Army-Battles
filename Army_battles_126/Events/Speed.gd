extends Area2D

func _ready() -> void:
	$AnimationPlayer.play("Cycle")
	Manager.add_sound(load("res://Sounds/Important/gas-gas-gaslqshort (1).mp3"), tree_exited, 4)

func _physics_process(delta: float) -> void:
	for body in get_overlapping_bodies():
		if body.is_in_group("Entity") and not body.is_in_group("Mole"):
			var direction = body.velocity.normalized()
			body.velocity += direction * 3
	get_tree().call_group("Mole","speedboost")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
