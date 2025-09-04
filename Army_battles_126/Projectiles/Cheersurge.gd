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
	if body.is_in_group("Entity"):
		if body.get_node("Attack").time_left < 1 and not body.scenepath == "res://Entities/Cheerleader.tscn" and body.get_node("Attack").time_left > 0:
			if body.player == player:
				body.get_node("Attack").start(0.05)
				#Manager.spawn("res://Effects/Pluscheer.tscn",body.global_position,0,player)
		elif body.get_node("Attack").time_left > 0 and not body.scenepath == "res://Entities/Cheerleader.tscn":
			if body.player == player:
				body.get_node("Attack").start(body.get_node("Attack").time_left - 1)
				#Manager.spawn("res://Effects/Pluscheer.tscn",body.global_position,0,player)
	
		if body.get_node("Spawn").time_left < 1 and not body.scenepath == "res://Entities/Cheerleader.tscn" and body.get_node("Spawn").time_left > 0:
			if body.player == player:
				body.get_node("Spawn").start(0.05)
				#Manager.spawn("res://Effects/Pluscheer.tscn",body.global_position,0,player)
		elif body.get_node("Spawn").time_left > 0 and not body.scenepath == "res://Entities/Cheerleader.tscn":
			if body.player == player:
				body.get_node("Spawn").start(body.get_node("Spawn").time_left - 1)
				#Manager.spawn("res://Effects/Pluscheer.tscn",body.global_position,0,player)
	
		if body.get_node("Attack2"):
			if body.get_node("Attack2").time_left < 1 and not body.scenepath == "res://Entities/Cheerleader.tscn" and body.get_node("Attack2").time_left > 0:
				if body.player == player:
					body.get_node("Attack2").start(0.05)
				#	Manager.spawn("res://Effects/Pluscheer.tscn",body.global_position,0,player)
			elif body.get_node("Attack2").time_left > 0 and not body.scenepath == "res://Entities/Cheerleader.tscn":
				if body.player == player:
					body.get_node("Attack2").start(body.get_node("Attack2").time_left - 1)
				#	Manager.spawn("res://Effects/Pluscheer.tscn",body.global_position,0,player)
func _on_timer_timeout():
	queue_free()
