extends Area2D

var speed = 4
var player = 1
var damaged = false

func _ready():
	if player == 1:
		$Sprite2D.modulate = Color(1, 0, 0)
	else:
		$Sprite2D.modulate = Color(0, 0, 1)

func _physics_process(delta):
	scale += Vector2(1.75,1.75) * delta
	if player == 1:
		$Sprite2D.modulate = Color(1, 0, 0)
	else:
		$Sprite2D.modulate = Color(0, 0, 1)
	global_position += Vector2(speed,0).rotated(rotation)

func _on_body_entered(body):
	if body.get("player") and damaged == false:
		if body.player != player:
			if body.get("speed"):
				if body.speed > 0:
					body.speed *= -1
					await get_tree().create_timer(3.5).timeout
					if is_instance_valid(body):
						if body.speed < 0:
							body.speed *= -1

func _on_timer_timeout():
	$AnimationPlayer.play("Hit")
	damaged = true

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
