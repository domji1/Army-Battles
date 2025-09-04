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
				body.get_node("Attack").start(body.get_node("Attack").time_left + 0.5)
				body.get_node("Spawn").start(body.get_node("Spawn").time_left + 0.5)
				if body.get_node("Attack2"):
					body.get_node("Attack2").start(body.get_node("Attack2").time_left + 0.5)
				body.velocity *= 0
				Manager.spawn("res://Effects/Frosthit.tscn",body.global_position,rotation_degrees,player)

func _on_timer_timeout():
	queue_free()
