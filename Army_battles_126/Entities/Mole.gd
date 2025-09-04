extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 5
var slow = 1.08
var distance
var sight = 200
var attackrange = 50
var HP = 3
var maxHP = 3
var hidesight = 75
var aboveground = true
var scenepath = "res://Entities/Mole.tscn"

func _ready():
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/The Cream of The top/galaxy-meme.mp3"), tree_exited, 9)
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)

func _physics_process(delta):
	aboveground = false
	if HP <= 0 and HP != -100:
		die()
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
		if global_position.x > 1140*Manager.gamescale:
			aboveground = true
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)
		if global_position.x < 12*Manager.gamescale:
			aboveground = true
	if $Spawn.time_left == 0:
		movement()
		attack()
	if aboveground == true:
		$Up.show()
		$Down.hide()
		$CollisionShape2D.disabled = false
	if aboveground == false:
		$Up.hide()
		$Down.show()
		$CollisionShape2D.disabled = true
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
				if global_position.distance_to(body.global_position) < hidesight:
					aboveground = true
	if sees == false and $Spawn.time_left == 0:
		if player == 1:
			global_rotation_degrees = 0
		else:
			global_rotation_degrees = 180
	if $Attack.time_left == 0:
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
							$Attack.start(0.625)
							$Punch.play_new()
							Manager.spawn("res://Projectiles/Minionslash.tscn",global_position,rotation_degrees,player)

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

func speedboost():
	var direction = velocity.normalized()
	velocity += direction * 3

func getcontrolled():
	add_to_group("Cursed")
	var bullet = preload("res://Effects/Cursed.tscn")
	var Bullet = bullet.instantiate()
	Bullet.position = Vector2(0,0)
	Bullet.top_level = false
	add_child(Bullet)

func getturret():
	if not is_in_group("Turret"):
		add_to_group("Turret")
		var bullet = preload("res://Effects/Placedturret.tscn")
		var Bullet = bullet.instantiate()
		Bullet.position = Vector2(0,0)
		Bullet.top_level = false
		Bullet.player = player
		add_child(Bullet)
