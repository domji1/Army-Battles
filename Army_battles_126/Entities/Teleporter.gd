extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 5
var slow = 1.08
var distance
var sight = INF
var attackrange = 50
var HP = 4
var maxHP = 4
var attackrange2 = INF
var scenepath = "res://Entities/Teleporter.tscn"
var targetposition = Vector2(0,0)

func _ready():
	if Manager.cool == true:
		Manager.add_sound(load("res://Sounds/Domenikpickedthese/certified-badass-movie-guy-retro-1-00-03.mp3"), tree_exited, 26)
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)

func _physics_process(delta):
	if HP <= 0 and HP != -100:
		die()
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)
	if $Spawn.time_left == 0:
		movement()
		attack()
		teleport()
	move_and_slide()
	velocity /= slow
func movement():
	distance = 100000
	sees = false
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				sees = true
				if global_position.distance_to(body.global_position) < sight:
					if global_position.distance_to(body.global_position) < distance:
						look_at(body.global_position)
						distance = global_position.distance_to(body.global_position) 
	if sees == false and $Spawn.time_left == 0:
		if player == 1:
			global_rotation_degrees = 0
		if player == 2:
			global_rotation_degrees = 180
	velocity += Vector2(speed,0).rotated(rotation)

func attack():
	distance = 100000
	sees = false
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				sees = true
				if global_position.distance_to(body.global_position) < attackrange:
					if global_position.distance_to(body.global_position) < distance:
						look_at(body.global_position)
						distance = global_position.distance_to(body.global_position)
						if $Attack.time_left == 0:
							$Attack.start(0.34)
							$Punch.play_new()
							Manager.spawn("res://Projectiles/Minionslash.tscn",global_position,rotation_degrees,player)

func teleport():
	distance = 100000
	sees = false
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				sees = true
				if global_position.distance_to(body.global_position) > attackrange and global_position.distance_to(body.global_position) < attackrange2:
					if global_position.distance_to(body.global_position) < distance:
						distance = global_position.distance_to(body.global_position)
						if $Attack2.time_left == 0:
							$Attack2.start(2.2)
							$GoingtoTP.start(1.1)

func die():
	if is_in_group("Bomb") and not is_in_group("Cursed"):
		Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
	if is_in_group("Webbed"):
		var removeweb = true
		remove_from_group("Webbed")
	if Manager.questtask == 2:
		if player == 1:
			Manager.p1deaths += 1
		else:
			Manager.p2deaths += 1
	if is_in_group("Cursed"):
		get_node("Attack").paused = false
		get_node("Spawn").paused = false
		if get_node("Attack2"):
			get_node("Attack2").paused = false
		remove_from_group("Cursed")
		$Cursed.queue_free()
		HP = maxHP
		if player == 1:
			player = 2
		else:
			player = 1
	else:
		if Manager.currentevent == 1:
			Manager.spawn("res://Events/Explodeondeath.tscn",global_position,rotation_degrees,player)
		queue_free()

func _on_goingto_tp_timeout() -> void:
	targetposition = Vector2(0,0)
	distance = 100000
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				sees = true
				if global_position.distance_to(body.global_position) < attackrange2:
					if global_position.distance_to(body.global_position) < distance:
						distance = global_position.distance_to(body.global_position)
						targetposition = body.global_position
	if targetposition != Vector2(0,0):
		var bullet = preload("res://Effects/Teleportconnection.tscn")
		var Bullet = bullet.instantiate()
		Bullet.point1 = global_position
		Bullet.point2 = targetposition
		Bullet.player = player
		Bullet.top_level = true
		get_parent().add_child(Bullet)
		Manager.spawn("res://Effects/Teleport.tscn",global_position,rotation_degrees,player)
		if player == 1:
			targetposition.x -= 10
		else:
			targetposition.x += 10
		targetposition.y += randf_range(-2,2)
		global_position = Vector2(targetposition.x, targetposition.y)
		Manager.spawn("res://Effects/Teleport.tscn",global_position,rotation_degrees,player)
