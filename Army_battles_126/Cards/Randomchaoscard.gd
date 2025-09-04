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
		if body.is_in_group("Entity"):
			var folder_path = "res://Entities/"
			var dir = DirAccess.open(folder_path)
			if dir == null:
				return
			var scenes = []
			for file_name in dir.get_files():
				if file_name.ends_with(".tscn") or file_name.ends_with(".scn"):
					scenes.append(folder_path + file_name)
			if scenes.size() == 0:
				pass
			else:
				randomize()
				var random_scene = scenes[randi() % scenes.size()]
				Manager.spawn(random_scene,body.global_position,rotation_degrees,body.player)
				body.queue_free()


	$CPUParticles2D.top_level = true
	$CPUParticles2D.global_position = global_position
	$CPUParticles2D.emitting = true
	var tween4 = get_tree().create_tween()
	tween4.tween_property(self, "scale", Vector2(6, 6), 0.5)
	var tween3 = get_tree().create_tween()
	tween3.tween_property(self, "modulate", Color(1,1,1,0), 0.5)

func _on_cpu_particles_2d_finished() -> void:
	queue_free()
