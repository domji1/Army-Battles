extends Area2D

var speed = 7
var damaged = false
var player = 1

func _ready():
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
func _physics_process(delta):
	if player == 1:
		$Sprite2D.modulate = Color(2, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 2)
	if damaged == false:
		global_position += Vector2(speed,0).rotated(rotation)

func _on_body_entered(body):
	if body.get("player"):
		if damaged == false:
			if body.player == player and not body.is_in_group("Turret") and not body.get("isshield") or body.is_in_group("Fortress") and not body.is_in_group("Turret"):
				if body.get("scenepath"):
					if body.scenepath != "res://Entities/Turretplacer.tscn":
						_on_timer_timeout()
						body.add_to_group("Turret")
						var bullet = preload("res://Effects/Placedturret.tscn")
						var Bullet = bullet.instantiate()
						Bullet.position = Vector2(0,0)
						Bullet.top_level = false
						Bullet.player = player
						body.add_child(Bullet)
				else:
					_on_timer_timeout()
					body.add_to_group("Turret")
					var bullet = preload("res://Effects/Placedturret.tscn")
					var Bullet = bullet.instantiate()
					Bullet.position = Vector2(0,0)
					Bullet.top_level = false
					Bullet.player = player
					body.add_child(Bullet)
func _on_timer_timeout():
	if damaged == false:
		damaged = true
		$AnimationPlayer.play("Hit")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
