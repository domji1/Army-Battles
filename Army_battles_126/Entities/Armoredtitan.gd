extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 1.7
var slow = 1.04
var distance
var sight = 300
var attackrange = 50
var HP = 13
var maxHP = 13
var dashrange = 220
var dashspeed = 285*2
var scenepath = "res://Entities/Armoredtitan.tscn"

func _ready():
	if Manager.cool == true:
		Manager.add_sound(load("res://Sounds/Animeweebsounds/RUMBLING,RUMBLING,ITS COMING RUMBLING,RUMBLING.mp3"), tree_exited, -25)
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
		dash()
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
							$Attack.start(1.1)
							$Punch.play_new()
							Manager.spawn("res://Projectiles/Clayslash.tscn",global_position,rotation_degrees,player)

func dash():
	distance = 100000
	sees = false
	for body in $Area2D.get_overlapping_bodies():
		if is_instance_valid(body):
			if body.get("player"):
				if body.player != player:
					sees = true
					if global_position.distance_to(body.global_position) > attackrange and global_position.distance_to(body.global_position) < dashrange:
						if global_position.distance_to(body.global_position) < distance:
							if $Attack2.time_left == 0:
								look_at(body.global_position)
								distance = global_position.distance_to(body.global_position)
								$Attack2.start(5.9)
								velocity += Vector2(dashspeed * speed /speed ** 2** 0.5,0).rotated(rotation)
								$AnimationPlayer.play("Dash")
								await get_tree().create_timer(0.5).timeout
								explosion()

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

func explosion():
	if $Spawn.time_left == 0:
		Manager.spawn("res://Projectiles/Explosion.tscn",$Marker2D.global_position,rotation_degrees,player)
