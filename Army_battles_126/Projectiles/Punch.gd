extends Area2D

var speed = 6
var damaged = false
var player = 1

func _ready():
	rotation_degrees += 90
	if randi_range(1,2) == 1:
		position += Vector2(4,0).rotated(rotation)
	else:
		position -= Vector2(4,0).rotated(rotation)
	rotation_degrees -= 90
	global_rotation_degrees += randf_range(-10,10)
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
				speed = 0
				body.HP -= 1

func _on_timer_timeout():
	queue_free()
