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
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				body.get_node("Attack").start(body.get_node("Attack").time_left + 2)
				body.get_node("Spawn").start(body.get_node("Spawn").time_left + 2)
				if body.get_node("Attack2"):
					body.get_node("Attack2").start(body.get_node("Attack2").time_left + 2)
				body.velocity *= 0
				Manager.spawn("res://Effects/Frosthit.tscn",body.global_position,rotation_degrees,player)
	$CPUParticles2D.top_level = true
	$CPUParticles2D.global_position = global_position
	$CPUParticles2D.emitting = true
	var tween4 = get_tree().create_tween()
	tween4.tween_property(self, "scale", Vector2(6, 6), 0.5)
	var tween3 = get_tree().create_tween()
	tween3.tween_property(self, "modulate", Color(1,1,1,0), 0.5)

func _on_cpu_particles_2d_finished() -> void:
	queue_free()
