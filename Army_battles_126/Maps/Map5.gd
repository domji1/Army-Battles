extends Node2D

func _physics_process(delta: float) -> void:
	for body in $Water.get_overlapping_bodies():
		if body.is_in_group("Entity"):
			body.velocity /= 1.06
