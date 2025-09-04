extends Node2D

func _physics_process(delta: float) -> void:
	for body in $Down.get_overlapping_bodies():
		if body.is_in_group("Entity"):
			body.velocity.y += body.speed
	for body in $Up.get_overlapping_bodies():
		if body.is_in_group("Entity"):
			body.velocity.y -= body.speed
