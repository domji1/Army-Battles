extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 5
var slow = 1.08
var distance
var sight = 270
var attackrange = 50
var attackrange2 = 280
var HP = 3
var maxHP = 3
var scenepath = "res://Entities/Anglerfish.tscn"
var attachedtoenemy = null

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
		Manager.add_sound(load("res://Sounds/Undadawater/lack-of-a-father-figure.mp3"), tree_exited, 0)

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
	unitdied()
	if attachedtoenemy != null:
		$Line2D.remove_point(0)
		$Line2D.remove_point(0)
		$Line2D.add_point($Marker2D.global_position)
		$Line2D.add_point(attachedtoenemy.global_position)
		if $Spawn.time_left == 0:
			attachedtoenemy.velocity += 8 * attachedtoenemy.global_position.direction_to(global_position)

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
	if $Attack.time_left == 0:
		if attachedtoenemy == null:
			velocity += Vector2(speed,0).rotated(rotation)
		else:
			velocity += Vector2(speed/2,0).rotated(rotation)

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
							$Attack.start(0.48)
							$Punch.play_new()
							Manager.spawn("res://Projectiles/Minionslash.tscn",global_position,rotation_degrees,player)
	distance = 100000
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				if global_position.distance_to(body.global_position) < attackrange2:
					if global_position.distance_to(body.global_position) < distance:
						look_at(body.global_position)
						distance = global_position.distance_to(body.global_position)
						if $Spawn.time_left == 0:
							if body.is_in_group("Entity"):
								if body.player != player and global_position.distance_to(body.global_position) < attackrange2 and attachedtoenemy == null:
									attachedtoenemy = body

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

func unitdied():
	if not is_instance_valid(attachedtoenemy):
		$Line2D.remove_point(0)
		$Line2D.remove_point(0)
		attachedtoenemy = null
	elif attachedtoenemy.player == player or attachedtoenemy.HP <= 0:
		$Line2D.remove_point(0)
		$Line2D.remove_point(0)
		attachedtoenemy = null
