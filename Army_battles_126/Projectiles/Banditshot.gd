extends Area2D

var speed = 6
var damaged = false
var player = 1

func _ready():
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
func _physics_process(delta):
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
	if damaged == false:
		global_position += Vector2(speed,0).rotated(rotation)

func _on_body_entered(body):
	if body.get("player"):
		if damaged == false:
			if body.player != player:
				damaged = true
				$AnimationPlayer.play("Hit")
				if body.player == 1 and player == 2:
					body.HP -= 1
					if body.HP <= 0 and not body.get("isshield"):
						Manager.p2gold += 1
						Manager.p1gold -= 1
						Manager.spawn("res://Effects/Plusgold.tscn",body.global_position,0,player)
						Manager.spawn("res://Effects/Minusgold.tscn",body.global_position,0,player)
				if body.player == 2 and player == 1:
					body.HP -= 1
					if body.HP <= 0 and not body.get("isshield"):
						Manager.p1gold += 1
						Manager.p2gold -= 1
						Manager.spawn("res://Effects/Plusgold.tscn",body.global_position,0,player)

func _on_timer_timeout():
	if damaged == false:
		damaged = true
		$AnimationPlayer.play("Hit")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
