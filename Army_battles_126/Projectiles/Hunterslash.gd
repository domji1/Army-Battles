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
			if body.player == 1 and player == 2:
				damaged = true
				body.HP -= 2
				if body.HP <= 0 and not body.get("isshield"):
					Manager.p2gold += 1
					Manager.spawn("res://Effects/Plusgold.tscn",body.global_position,0,player)
			if body.player == 2 and player == 1:
				damaged = true
				body.HP -= 2
				if body.HP <= 0 and not body.get("isshield"):
					Manager.p1gold += 1
					Manager.spawn("res://Effects/Plusgold.tscn",body.global_position,0,player)

func _on_timer_timeout():
	queue_free()


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
