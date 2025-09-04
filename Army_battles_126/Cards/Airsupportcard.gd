extends Sprite2D

var player = 1

func _ready() -> void:
	if player == 1:
		$CPUParticles2D.modulate = Color(1,0,0)
	else:
		$CPUParticles2D.modulate = Color(0,0,1)
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", Vector2(Manager.center, 330*Manager.gamescale), 0.5)
	if player == 1:
		var tween2 = get_tree().create_tween()
		tween2.tween_property(self, "rotation_degrees", 90, 0.5)
	else:
		var tween2 = get_tree().create_tween()
		tween2.tween_property(self, "rotation_degrees", -90, 0.5)
	await tween.finished
	for i in 8:
		if player == 1:
			Manager.spawn("res://Entities/Guard.tscn",Vector2(randi_range(Manager.center, Manager.center * 1.7), randi_range(60*Manager.gamescale,600*Manager.gamescale)),0,player)
		else:
			Manager.spawn("res://Entities/Guard.tscn",Vector2(randi_range(Manager.center, Manager.center * 0.3), randi_range(60*Manager.gamescale,600*Manager.gamescale)),0,player)
	$CPUParticles2D.top_level = true
	$CPUParticles2D.global_position = global_position
	$CPUParticles2D.emitting = true
	var tween4 = get_tree().create_tween()
	tween4.tween_property(self, "scale", Vector2(6, 6), 0.5)
	var tween3 = get_tree().create_tween()
	tween3.tween_property(self, "modulate", Color(1,1,1,0), 0.5)

func _on_cpu_particles_2d_finished() -> void:
	queue_free()
