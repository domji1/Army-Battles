extends Area2D

var speed = 6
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
			if body.player != player:
				sees = true
				if global_position.distance_to(body.global_position) < sight:
					if global_position.distance_to(body.global_position) < distance:
						look_at(body.global_position)
						distance = global_position.distance_to(body.global_position) 
	if damaged == false:
		global_position += Vector2(speed,0).rotated(rotation)

func _on_body_entered(body):
	if body.get("player"):
		if damaged == false:
			if body.player != player:
				damaged = true
				$AnimationPlayer.play("Hit")
				body.HP -= 1
				var bullet = preload("res://Effects/Poison.tscn")
				var Bullet = bullet.instantiate()
				Bullet.position = Vector2(0,0)
				Bullet.top_level = false
				body.add_child(Bullet)

func _on_timer_timeout():
	if damaged == false:
		damaged = true
		$AnimationPlayer.play("Hit")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
