extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 5
var slow = 1.08
var distance
var sight = 300
var attackrange = 200
var HP = 1
var maxHP = 1
var scenepath = "res://Entities/Puppeteer.tscn"
var stunnedunit = null

func _ready():
	$Line2D.top_level = true
	$Line2D.global_position = Vector2(0,0)
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/New Wave/das-war-ein-befehl_6M3MPtl.mp3"), tree_exited, 24)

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
		attack()
		movement()
	unitdied()
	if stunnedunit != null:
		$Line2D.remove_point(0)
		$Line2D.remove_point(0)
		$Line2D.add_point(global_position)
		$Line2D.add_point(stunnedunit.global_position)
	move_and_slide()
	velocity /= slow
func movement():
	distance = 100000
	sees = false
	for body in $Area2D.get_overlapping_bodies():
		if body.is_in_group("Entity"):
			if body.player != player and body.get_node("Attack").paused == false:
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
	if $Attack.time_left == 0:
		velocity += Vector2(speed,0).rotated(rotation)

func attack():
	for body in $Area2D.get_overlapping_bodies():
		if body.is_in_group("Entity"):
			if body.player != player and global_position.distance_to(body.global_position) < attackrange and $Attack.time_left == 0 and body.scenepath != scenepath:
				body.player = player
				get_node("Attack").paused = true
				get_node("Spawn").start(body.get_node("Spawn").time_left + 0.05)
				get_node("Spawn").paused = true
				stunnedunit = body
				velocity *= 0
				$Attack.start(4)

func die():
	if is_in_group("Bomb") and not is_in_group("Cursed"):
		Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
	$Line2D.remove_point(0)
	$Line2D.remove_point(0)
	if is_instance_valid(stunnedunit):
		stunnedunit.player = 3 - player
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

func unitdied():
	if not is_instance_valid(stunnedunit):
		get_node("Attack").paused = false
		get_node("Spawn").paused = false
		$Line2D.remove_point(0)
		$Line2D.remove_point(0)
		stunnedunit = null
	elif stunnedunit.HP <= 0:
		get_node("Attack").paused = false
		get_node("Spawn").paused = false
		$Line2D.remove_point(0)
		$Line2D.remove_point(0)
		stunnedunit.player = 3 - player
		stunnedunit = null
