extends Area2D

var speed = 4
var damaged = false
var player = 1
var firer
var following = false
func _ready():
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
func _physics_process(delta):
	$Sprite2D.rotation_degrees += 360 * delta
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
	global_position += Vector2(speed,0).rotated(rotation)
	if following:
		if is_instance_valid(firer):
			look_at(firer.global_position)
		if not is_instance_valid(firer):
			queue_free()
func _on_body_entered(body):
	if body.get("player"):
		if damaged == false:
			if body.player != player:
				damaged = true
				following = true
				body.HP -= 1
	if body == firer:
		body.hasdisk = true
		queue_free()
func _on_timer_timeout():
	if damaged == false:
		damaged = true
		following = true
