extends Node2D

var direction = 1

func _ready() -> void:
	if randi_range(1,2) == 1:
		direction *= -1
		$Area2D/CPUParticles2D.direction.x *= -1
func _physics_process(delta: float) -> void:
	for body in $Area2D.get_overlapping_bodies():
		if body.is_in_group("Entity"):
			if body.scenepath != "res://Entities/Demonsummoner.tscn" and body.scenepath != "res://Entities/Mysteryegg.tscn":
				body.velocity += Vector2(direction*2,0)

func _on_timer_timeout() -> void:
	$Timer.start()
	direction *= -1
	$Area2D/CPUParticles2D.direction.x *= -1
