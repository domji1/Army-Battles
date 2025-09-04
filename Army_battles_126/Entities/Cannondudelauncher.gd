extends CharacterBody2D # should cost 7

@export var player = 1
var sees = false
var speed = 2
var slow = 1.04
var distance
var sight = 300
var attackrange = 200
var HP = 3
var maxHP = 3
var scenepath = "res://Entities/Cannondudelauncher.tscn"

func _ready():
	$Attack.start(0.1)
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	if player == 2:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)
	
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/New Wave/they-fly-now.mp3"), tree_exited, 24, 0, true)

func _physics_process(delta):
	if HP <= 0 and HP != -100:
		die()
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	if player == 2:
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
			if player == 1:
				if body.player == 2:
					sees = true
					if global_position.distance_to(body.global_position) < sight:
						if global_position.distance_to(body.global_position) < distance:
							look_at(body.global_position)
							distance = global_position.distance_to(body.global_position) 
			if player == 2:
				sees = true
				if body.player == 1:
					if global_position.distance_to(body.global_position) < sight:
						if global_position.distance_to(body.global_position) < distance:
							look_at(body.global_position)
							distance = global_position.distance_to(body.global_position) 
	if sees == false and $Spawn.time_left == 0:
		if player == 1:
			global_rotation_degrees = 0
		if player == 2:
			global_rotation_degrees = 180
	if $Attack.time_left == 0:
		if (player == 1 and Manager.p1gold > 0) or (player == 2 and Manager.p2gold > 0):
			velocity += Vector2(speed,0).rotated(rotation)

func attack():
	distance = 100000
	sees = false
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if player == 1 and Manager.p1gold > 0:
				if body.player == 2:
					sees = true
					if global_position.distance_to(body.global_position) < attackrange:
						if $Attack.time_left == 0:
							$Attack.start(0.85)
							$Throw.play_new()
							Manager.p1gold -= 1
							velocity -= Vector2(75,0).rotated(rotation)
							Manager.spawn("res://Entities/Cannondude.tscn",$Marker2D.global_position,rotation_degrees,player,null,null,null,1)
			if player == 2 and Manager.p2gold > 0:
				sees = true
				if body.player == 1:
					if global_position.distance_to(body.global_position) < attackrange:
						if $Attack.time_left == 0:
							$Attack.start(0.85)
							$Throw.play_new()
							Manager.p2gold -= 1
							velocity -= Vector2(75,0).rotated(rotation)
							Manager.spawn("res://Entities/Cannondude.tscn",$Marker2D.global_position,rotation_degrees,player,null,null,null,1)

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
