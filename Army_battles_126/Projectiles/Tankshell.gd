extends Area2D

var speed = 5.5
var player = 1

func _ready():
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	else:
		rotation_degrees += 180
		$Sprite2D.modulate = Color(0.5, 0.5, 1)

func _physics_process(delta):
	if scale.x == 0:
		queue_free()
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	else:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
	global_position += Vector2(speed,0).rotated(rotation)

func _on_body_entered(body):
	if body.get("player"):
		if body.player != player:
			_on_timer_timeout()

func _on_timer_timeout():
	Manager.spawn("res://Projectiles/Explosion.tscn",global_position,rotation_degrees,player)
	queue_free()
