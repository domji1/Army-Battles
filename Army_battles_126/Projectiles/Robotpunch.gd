extends Area2D

var player = 1
var damaged = false

func _ready():
	$AnimationPlayer.play("Punch")
	if player == 1:
		$Sprite2D.modulate = Color(2, 0.5, 0.5)
		$Sprite2D2.modulate = Color(2, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 2)
		$Sprite2D2.modulate = Color(0.5, 0.5, 2)
func _physics_process(delta):
	if player == 1:
		$Sprite2D.modulate = Color(2, 0.5, 0.5)
		$Sprite2D2.modulate = Color(2, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 2)
		$Sprite2D.modulate = Color(0.5, 0.5, 2)

func _on_body_entered(body):
	if damaged == false:
		if body.get("player"):
			if body.player == 1 and player == 2 or body.player == 2 and player == 1:
				body.HP -= 1
				damaged = true
func _on_timer_timeout():
	queue_free()
