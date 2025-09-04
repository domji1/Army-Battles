extends Sprite2D

var hits = 0
var bullet = preload("res://Effects/Infected.tscn")

func _on_timer_timeout() -> void:
	get_parent().HP -= 1
	hits = 0
	$Timer.start()

func _on_timer_2_timeout() -> void:
	for body in $Area2D.get_overlapping_bodies():
		if not body.is_in_group("Sick") and body.is_in_group("Entity") and hits < 2 and global_position.distance_to(body.global_position) < 75 and body != get_parent() and get_parent().get_node("Spawn").time_left == 0:
			hits += 1
			body.add_to_group("Sick")
			
			var Bullet = bullet.instantiate()
			Bullet.position = Vector2(0,0)
			Bullet.top_level = false
			body.add_child(Bullet)
