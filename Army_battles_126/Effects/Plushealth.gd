extends CPUParticles2D

var player = 1

func _ready():
	if player == 1:
		modulate = Color(1,0,0)
	else:
		modulate = Color(0,0,1)
	emitting  = true

func _on_finished():
	queue_free()
