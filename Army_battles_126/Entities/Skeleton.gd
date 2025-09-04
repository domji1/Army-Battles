extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 5
var slow = 1.08
var distance
var sight = 200
var attackrange = 50
var HP = 6
var maxHP = 6
var resurected = false
var scenepath = "res://Entities/Skeleton.tscn"

func _ready():
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)
	
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/Important/spooky-scary-skeleton_WnTSX24.mp3"), tree_exited, 24)

func _physics_process(delta):
	$Bones/Label.text = str(round($Resurection.time_left))
	if HP <= 0 and HP != -100:
		die()
	if player == 1 and $Bones.visible == false:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	elif $Bones.visible == false:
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
							$Attack.start(0.7)
							$Punch.play_new()
							Manager.spawn("res://Projectiles/Minionslash.tscn",global_position,rotation_degrees,player)

func die():
	velocity *= 0
	global_rotation_degrees = 0
	if is_in_group("Bomb") and not is_in_group("Cursed"):
		Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
		remove_from_group("Bomb")
		get_node("Placedbomb").queue_free()
	if is_in_group("Webbed"):
		var removeweb = true
		remove_from_group("Webbed")
	if resurected == false:
		resurected = true
		$Resurection.start(8)
		$Spawn.start(8)
		$Attack.start(8)
		$CollisionShape2D.disabled = true
		$Body.visible = false
		$Bones.visible = true
	if is_in_group("Turret"):
		remove_from_group("Turret")
		$Placedturret.queue_free()
	elif $Resurection.time_left == 0:
		if is_in_group("Cursed"):
			get_node("Attack").paused = false
			get_node("Spawn").paused = false
			if get_node("Attack2"):
				get_node("Attack2").paused = false
			remove_from_group("Cursed")
			$Cursed.queue_free()
			resurected = false
			HP = maxHP
			if Manager.questtask == 2:
				if player == 1:
					Manager.p1deaths += 1
				else:
					Manager.p2deaths += 1
			if player == 1:
				player = 2
			else:
				player = 1
		else:
			if Manager.questtask == 2:
				if player == 1:
					Manager.p1deaths += 1
				else:
					Manager.p2deaths += 1
			if Manager.currentevent == 1:
				Manager.spawn("res://Events/Explodeondeath.tscn",global_position,rotation_degrees,player)
			queue_free()

func _on_resurection_timeout() -> void:
	$Bones.visible = false
	$Body.visible = true
	$CollisionShape2D.disabled = false
	HP = maxHP
