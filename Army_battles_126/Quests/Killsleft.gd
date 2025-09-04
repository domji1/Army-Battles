extends Node2D
var player = 1

func _physics_process(delta: float) -> void:
	if player == 1:
		$Label.text = str(20 - Manager.p2deaths)
		modulate = Color(1,0,0)
	else:
		$Label.text = str(20 -Manager.p1deaths)
		modulate = Color(0,0,1)
