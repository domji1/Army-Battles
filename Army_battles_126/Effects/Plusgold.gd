extends CPUParticles2D

var player = 1

func _ready():
	emitting = true


func _on_finished():
	queue_free()
