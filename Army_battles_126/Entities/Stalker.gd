extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 5
var slow = 1.08
var distance
var sight = 300
var attackrange = 150
var attackrange2 = 155
var HP = 1
var maxHP = 1
var scenepath = "res://Entities/Stalker.tscn"

func _ready():
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/Important/sound-files-cs-go-sas-sneaky-beaky-like-only.mp3"), tree_exited, 24)
	$Attack.start(0.1)
	$Attack2.start(0.1)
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
		attack2()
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
	if $Attack.time_left > 0 and sees == true:
		velocity -= Vector2(speed/2.5,0).rotated(rotation)
	else:
		velocity += Vector2(speed,0).rotated(rotation)

func attack():
	distance = 100000
	sees = false
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				sees = true
				if global_position.distance_to(body.global_position) < attackrange:
					if $Attack.time_left == 0:
						$Attack.start(2.1)
						$Shoot.play_new()
						Manager.spawn("res://Projectiles/Ninjastar.tscn",$Marker2D.global_position,rotation_degrees,player)

func attack2():
	distance = 100000
	sees = false
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				sees = true
				if global_position.distance_to(body.global_position) < attackrange2:
					if $Attack2.time_left == 0:
						$Attack2.start(9)
						$Invisible.start(4.5)
						$Sprite2D.self_modulate = Color(1,1,1,0.5)
						$CollisionShape2D.disabled = true
	for body in $Area2D.get_overlapping_areas():
		if body.is_in_group("Longrangeprojectile"):
			if body.player != player:
				sees = true
				if global_position.distance_to(body.global_position) < 50:
					if $Attack2.time_left == 0:
						$Attack2.start(9)
						$Invisible.start(4.5)
						$Sprite2D.self_modulate = Color(1,1,1,0.5)
						$CollisionShape2D.disabled = true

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

func _on_invisible_timeout() -> void:
	$Sprite2D.self_modulate = Color(1,1,1,1)
	$CollisionShape2D.disabled = false
