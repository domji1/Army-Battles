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
			if body.player == 1 and player == 2 and not body.is_in_group("Cursed"):
				_on_timer_timeout()
				damaged = true
				if not body.get("isshield"):
					body.add_to_group("Cursed")
					var bullet = preload("res://Effects/Cursed.tscn")
					var Bullet = bullet.instantiate()
					Bullet.position = Vector2(0,0)
					Bullet.top_level = false
					body.add_child(Bullet)
			if body.player == 2 and player == 1 and not body.is_in_group("Cursed"):
				_on_timer_timeout()
				damaged = true
				if not body.get("isshield"):
					body.add_to_group("Cursed")
					var bullet = preload("res://Effects/Cursed.tscn")
					var Bullet = bullet.instantiate()
					Bullet.position = Vector2(0,0)
					Bullet.top_level = false
					body.add_child(Bullet)

func _on_timer_timeout():
	if damaged == false:
		damaged = true
		$AnimationPlayer.play("Hit")
		$Timer.start(0.6)
	else:
		queue_free()


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
