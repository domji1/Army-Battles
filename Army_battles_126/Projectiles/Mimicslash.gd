extends Area2D

var speed = 3
var damaged = false
var player = 1
var firer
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
				if body.HP <= 0 and body.get("scenepath"):
					if is_instance_valid(firer):
						Manager.spawn(body.scenepath,firer.global_position,firer.rotation_degrees,player)
						firer.queue_free()

func _on_timer_timeout():
	queue_free()
