extends Area2D

var reward 
var hit = false

func _ready() -> void:
	reward = randi_range(1,4)
	if reward == 1:
		$Powerup.texture = load("res://Sprites/Coinshot.png")
	elif reward == 2:
		$Powerup.texture = load("res://Sprites/Heart.png")
		$Powerup.modulate = Color(1,0,0)
		$Powerup.scale *= 6
	elif reward == 3:
		$Powerup.texture = load("res://Sprites/Tankturret.png")
	else:
		$Powerup.texture = load("res://Sprites/Placedbomb.png")
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Entity") and hit == false:
		hit = true
		if reward == 1:
			if body.player == 1:
				Manager.p1gold += 2
				Manager.spawn("res://Effects/Plusgold.tscn",global_position,0,1)
				Manager.spawn("res://Effects/Plusgold.tscn",global_position,0,1)
			else:
				Manager.p2gold += 2
				Manager.spawn("res://Effects/Plusgold.tscn",global_position,0,2)
				Manager.spawn("res://Effects/Plusgold.tscn",global_position,0,2)
		elif reward == 2:
			if body.player == 1:
				Manager.p1HP += 1
			else:
				Manager.p2HP += 1
		elif reward == 3:
			body.add_to_group("Turret")
			var bullet = preload("res://Effects/Placedturret.tscn")
			var Bullet = bullet.instantiate()
			Bullet.position = Vector2(0,0)
			Bullet.top_level = false
			Bullet.player = body.player
			body.add_child(Bullet)
		else:
			body.add_to_group("Bomb")
			var bullet = preload("res://Effects/Placedbomb.tscn")
			var Bullet = bullet.instantiate()
			Bullet.position = Vector2(0,0)
			Bullet.top_level = false
			body.add_child(Bullet)
		queue_free()
