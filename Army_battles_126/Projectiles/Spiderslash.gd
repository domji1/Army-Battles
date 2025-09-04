extends Area2D

var speed = 3
var damaged = false
var player = 1

func _ready():
	$AnimationPlayer.play("Slash")
	if player == 1:
		$Sprite2D.modulate = Color(2, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 2)
func _physics_process(delta):
	if player == 1:
		$Sprite2D.modulate = Color(2, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 2)
	global_position += Vector2(speed,0).rotated(rotation)

func _on_body_entered(body):
	if body.get("player"):
		if damaged == false:
			if body.player != player:
				damaged = true
				body.HP -= 1
				if not body.get("isshield") and body.get("speed") and not body.is_in_group("Webbed"):
					var bullet = preload("res://Effects/Web.tscn")
					var Bullet = bullet.instantiate()
					Bullet.position = Vector2(0,0)
					body.add_to_group("Webbed")
					body.speed /= 100000000000.0
					body.velocity *= 0
					Bullet.top_level = false
					body.add_child(Bullet)

func _on_timer_timeout():
	queue_free()
