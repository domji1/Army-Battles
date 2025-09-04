extends Area2D

var player = 1

func _ready():
	$AnimationPlayer.play("Spin")
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
func _physics_process(delta):
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)

func _on_body_entered(body):
	if body.get("player"):
		if body.HP > 0 and body.HP < body.maxHP:
			if body.player == 1 and player == 1 or body.player == 2 and player == 2:
				body.HP += 1
				Manager.spawn("res://Effects/Plushealth.tscn",body.global_position,0,player)

func _on_timer_timeout():
	queue_free()
