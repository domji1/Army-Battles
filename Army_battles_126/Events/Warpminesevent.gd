extends Node2D
var player = 0
func _ready() -> void:
	
	$AnimationPlayer.play("Dance")
	await get_tree().create_timer(0.05).timeout
	var bodies = []
	
	for body in $Area2D.get_overlapping_bodies():
		if body.is_in_group("Entity"):
			body.get_node("Attack").start(body.get_node("Attack").time_left + 60.0)
			body.get_node("Spawn").start(body.get_node("Spawn").time_left + 60.0)
			if body.get_node("Attack2"):
				body.get_node("Attack2").start(body.get_node("Attack2").time_left + 60)
			body.velocity *= 0
			body.get_node("CollisionShape2D").disabled = true
			if body.has_node("Shield"):
				body.get_node("Shield").get_node("CollisionShape2D").disabled = true
			if body.has_node("Shieldcircle"):
				body.get_node("Shieldcircle").get_node("CollisionShape2D").disabled = true
			body.visible = false
			Manager.spawn("res://Effects/Warpminemarker.tscn",body.global_position,rotation_degrees,body.player,null,60)
			bodies.append(body)
	await get_tree().create_timer(60).timeout
	for body in bodies:
		if is_instance_valid(body):
			if body.is_in_group("Entity"):
				body.visible = true
				if body.has_node("CollisionShape2D"):
					body.get_node("CollisionShape2D").disabled = false
				if body.get_node("Shield"):
					body.get_node("Shield").get_node("CollisionShape2D").disabled = false
				if body.get_node("Shieldcircle"):
					body.get_node("Shieldcircle").get_node("CollisionShape2D").disabled = false
