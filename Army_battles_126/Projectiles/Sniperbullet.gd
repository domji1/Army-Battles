extends Area2D

var speed = 5
var damaged = false
var player = 1
var sees = false
var sight = 200
var distance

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
	sees = false
	distance = 100000
	for body in $Sight.get_overlapping_bodies():
		if body.get("player") and damaged == false:
			if player == 1:
				if body.player == 2:
					sees = true
					if global_position.distance_to(body.global_position) < sight:
						if global_position.distance_to(body.global_position) < distance:
							look_at(body.global_position)
							distance = global_position.distance_to(body.global_position) 
			if player == 2 and damaged == false:
				sees = true
				if body.player == 1:
					if global_position.distance_to(body.global_position) < sight:
						if global_position.distance_to(body.global_position) < distance:
							look_at(body.global_position)
							distance = global_position.distance_to(body.global_position) 
	if damaged == false:
		global_position += Vector2(speed,0).rotated(rotation)

func _on_body_entered(body):
	if body.get("player"):
		if damaged == false:
			if body.player == 1 and player == 2 or body.player == 2 and player == 1:
				damaged = true
				$AnimationPlayer.play("Hit")
				body.HP -= 2

func _on_timer_timeout():
	if damaged == false:
		damaged = true
		$AnimationPlayer.play("Hit")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
