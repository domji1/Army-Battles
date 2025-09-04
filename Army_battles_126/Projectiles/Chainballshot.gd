extends Area2D

var speed = 10
var player = 1
var distance = INF

func _ready():
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)

func _physics_process(delta):
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
	global_position += Vector2(speed,0).rotated(rotation)

func _on_body_entered(body):
	if body.get("player") and $AnimationPlayer.is_playing() == false:
		if body.player != player:
			body.HP -= 1
			if body.HP <= 0:
				$Timer.start()
				distance = INF
				for target in $Sight.get_overlapping_bodies():
					if target.get("player"):
						if target.player != player and target.HP > 0:
							if global_position.distance_to(target.global_position) < distance:
								look_at(target.global_position)
								distance = global_position.distance_to(target.global_position) 
			else:
				$AnimationPlayer.play("Hit")
				speed = 0

func _on_timer_timeout():
	$AnimationPlayer.play("Hit")
	speed = 0

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
