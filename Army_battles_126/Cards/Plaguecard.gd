extends Sprite2D

var player = 1

func _ready() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", Vector2(Manager.center, 330*Manager.gamescale), 0.5)
	if player == 1:
		var tween2 = get_tree().create_tween()
		tween2.tween_property(self, "rotation_degrees", 90, 0.5)
	else:
		var tween2 = get_tree().create_tween()
		tween2.tween_property(self, "rotation_degrees", -90, 0.5)
	await tween.finished
	var hits = 0
	for body in $Area2D.get_overlapping_bodies():
		if body.is_in_group("Entity"):
			if body.player != player and hits < 3:
				hits += 1
				body.add_to_group("Sick")
				var bullet = preload("res://Effects/Infected.tscn")
				var Bullet = bullet.instantiate()
				Bullet.position = Vector2(0,0)
				Bullet.top_level = false
				body.add_child(Bullet)
	$CPUParticles2D.top_level = true
	$CPUParticles2D.global_position = global_position
	$CPUParticles2D.emitting = true
	var tween4 = get_tree().create_tween()
	tween4.tween_property(self, "scale", Vector2(6, 6), 0.5)
	var tween3 = get_tree().create_tween()
	tween3.tween_property(self, "modulate", Color(1,1,1,0), 0.5)

func _on_cpu_particles_2d_finished() -> void:
	queue_free()
