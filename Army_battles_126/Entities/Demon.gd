extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 7
var slow = 1.08
var distance
var sight = INF
var attackrange = 75
var attackrange2 = 200
var HP = 20
var maxHP = 20
var shotsfired = 0
var scenepath = "res://Entities/Demon.tscn"

func _ready():
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)
	
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/Important/you-spin-me-right-round.mp3"), tree_exited, 24)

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
		else:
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
							$Attack.start(0.3)
							$Punch.play_new()
							Manager.spawn("res://Projectiles/Demonslash.tscn",global_position,rotation_degrees,player)
	distance = 100000
	sees = false
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				sees = true
				if global_position.distance_to(body.global_position) < attackrange2:
					if $Attack2.time_left == 0:
						if shotsfired < 5:
							$Attack2.start(0.05)
							shotsfired += 1
						else:
							shotsfired = 0
							$Attack2.start(3)
						$Shoot.play_new()
						Manager.spawn("res://Projectiles/Fireball.tscn",$Marker2D.global_position,rotation_degrees,player)
	if $Attack2.time_left == 0:
		if shotsfired > 0:
			$Attack2.start(0.05)
			shotsfired += 1
			$Shoot.play_new()
			Manager.spawn("res://Projectiles/Fireball.tscn",$Marker2D.global_position,rotation_degrees,player)
		if shotsfired > 4:
			$Attack2.start(3)
			shotsfired = 0
			$Shoot.play_new()
			Manager.spawn("res://Projectiles/Fireball.tscn",$Marker2D.global_position,rotation_degrees,player)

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
