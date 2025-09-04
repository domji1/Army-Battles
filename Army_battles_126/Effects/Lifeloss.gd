extends CPUParticles2D

var player = 1

func _ready():
	emitting = true
	if player == 1:
		rotation_degrees = 0
		modulate = Color(1, 0, 0)
	else:
		rotation_degrees = 180
		modulate = Color(0, 0, 1)

func _on_finished():
	queue_free()
