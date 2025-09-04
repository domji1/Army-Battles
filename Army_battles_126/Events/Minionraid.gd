extends Node2D

func _ready() -> void:
	scale *= Manager.gamescale
	for child in get_children():
		if child.get("scale"):
			child.scale /= Manager.gamescale
	$AnimationPlayer.play("Dance")

func _physics_process(delta: float) -> void:
	if get_child_count() < 3:
		queue_free()
