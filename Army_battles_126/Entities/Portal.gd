extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 2.9
var slow = 1.1
var distance
var sight = 600
var attackrange = 600
var HP = 4
var maxHP = 4
var scenepath = "res://Entities/Portal.tscn"

func _ready():
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/The Cream of The top/eagle-rahhh.mp3"), tree_exited, 0, 0, true)
	if player == 1:
		global_rotation_degrees = 0
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
		$CPUParticles2D.modulate = Color(1, 0, 0)
	else:
		global_rotation_degrees = 180
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
		$CPUParticles2D.modulate = Color(0, 0, 1)

func _physics_process(delta):
	if HP <= 0 and HP != -100:
		die()
	if player == 1:
		global_rotation_degrees = 0
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
		$CPUParticles2D.modulate = Color(1, 0, 0)
	else:
		global_rotation_degrees = 180
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
		$CPUParticles2D.modulate = Color(0, 0, 1)
	if $Spawn.time_left == 0:
		movement()
		if $Attack.time_left == 0 and sees == true:
			attack()
	move_and_slide()
	velocity /= slow
func movement() -> void:
	distance = INF
	sees = false
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player") and global_position.distance_to(body.global_position) < sight:
			if body.player != player:
				sees = true
	if sees == false and $Attack.time_left == 0:
		velocity += Vector2(speed,0).rotated(rotation)

func attack():
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				sees = true
				if global_position.distance_to(body.global_position) < sight and global_position.distance_to(body.global_position) > 50 and not body.get("isshield"):
					if global_position.distance_to(body.global_position) < distance and $Attack.time_left == 0:
						distance = global_position.distance_to(body.global_position) 
						$Attack.start(6.5)
						var bullet = preload("res://Effects/Teleportconnection.tscn")
						var Bullet = bullet.instantiate()
						Bullet.point1 = $CPUParticles2D.global_position
						Bullet.point2 = body.global_position
						Bullet.player = player
						Bullet.top_level = true
						get_parent().add_child(Bullet)
						Manager.spawn("res://Effects/Teleport.tscn",body.global_position,rotation_degrees,player)
						body.global_position = $CPUParticles2D.global_position
						Manager.spawn("res://Effects/Teleport.tscn",body.global_position,rotation_degrees,player)
						body.get_node("Attack").start(body.get_node("Attack").time_left + 0.75)
						body.get_node("Spawn").start(body.get_node("Spawn").time_left + 0.75)
						if body.get_node("Attack2"):
							body.get_node("Attack2").start(body.get_node("Attack2").time_left + 0.75)
						body.velocity *= 0

func die():
	if is_in_group("Bomb") and not is_in_group("Cursed"):
		Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
	if is_in_group("Bomb"):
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
