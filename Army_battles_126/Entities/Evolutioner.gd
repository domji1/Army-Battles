extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 0
var slow = 0
var distance
var sight = 0
var dead = false
var attackrange = 50
var HP = 0
var maxHP = 0
var cooldown
@export var level = 1
var movementtype = 1 #1is melee 2 is ranged
var scenepath = "res://Entities/Evolutioner.tscn"
var attackprojectile = str("res://Projectiles/Minionslash.tscn")
var levelbehaivors := {
	1: {
		"projectile": "res://Projectiles/Minionslash.tscn",
		"cooldown": 0.25,
		"speed" : 5,
		"range" : 50,
		"sight" : 200,
		"slow" : 1.08,
		"movementtype" : 1,
		"HP" : 5
	},
	2: {
		"projectile": "res://Projectiles/Evolutionshot.tscn",
		"cooldown": 1.5,
		"speed" : 5,
		"range" : 150,
		"slow" : 1.08,
		"sight" : 300,
		"movementtype" : -1,
		"HP" : 5
	},
	3: {
		"projectile": "res://Projectiles/Tripleevolutionshot.tscn",
		"cooldown": 2.5,
		"speed" : 5,
		"range" : 150,
		"slow" : 1.08,
		"sight" : 300,
		"movementtype" : -1,
		"HP" : 6
	},
	4: {
		"projectile": "res://Projectiles/Minionslash.tscn",
		"cooldown": 0.25,
		"speed" : 8.5,
		"range" : 50,
		"slow" : 1.08,
		"sight" : 100000,
		"movementtype" : 1,
		"HP" : 10
	},
	5: {
		"projectile": "res://Projectiles/Minionslash.tscn",
		"cooldown": 0.75,
		"speed" : 4,
		"range" : 50,
		"slow" : 1.08,
		"sight" : 200,
		"movementtype" : 1,
		"HP" : 30
	}
}

func _ready():
	_on_resurection_timeout()
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/Newseasonofsounds/cut_cut_y2mate_Gtxylgf.mp3"), tree_exited, 30)

func _physics_process(delta):
	$Bones/Label.text = str(round($Resurection.time_left))
	if HP <= 0 and dead == false:
		die()
	if player == 1 and dead == false:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	elif dead == false:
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
	if movementtype == 1:
		if $Attack.time_left == 0:
			velocity += Vector2(speed,0).rotated(rotation)
	else:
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
					if global_position.distance_to(body.global_position) < distance:
						look_at(body.global_position)
						distance = global_position.distance_to(body.global_position)
						if $Attack.time_left == 0:
							$Attack.start(cooldown)
							$Punch.play_new()
							Manager.spawn(str(attackprojectile),global_position,rotation_degrees,player)

func die():
	dead = true
	velocity *= 0
	global_rotation_degrees = 0
	if is_in_group("Bomb") and not is_in_group("Cursed"):
		Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
		remove_from_group("Bomb")
		get_node("Placedbomb").queue_free()
	if is_in_group("Webbed"):
		var removeweb = true
		remove_from_group("Webbed")
	if level == 5:
		if is_in_group("Cursed"):
			get_node("Attack").paused = false
			get_node("Spawn").paused = false
			if get_node("Attack2"):
				get_node("Attack2").paused = false
			remove_from_group("Cursed")
			$Cursed.queue_free()
			level = 1
			_on_resurection_timeout()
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
	if level < 5:
		level += 1
		$Resurection.start(6)
		$Spawn.start(6)
		$Attack.start(6)
		$CollisionShape2D.disabled = true
		$Body.visible = false
		$Bones.visible = true
	if is_in_group("Turret"):
		remove_from_group("Turret")
		$Placedturret.queue_free()

func _on_resurection_timeout() -> void:
	$Bones.visible = false
	$Body.visible = true
	$CollisionShape2D.disabled = false
	maxHP = levelbehaivors[level]["HP"]
	HP = maxHP
	speed = levelbehaivors[level]["speed"]
	sight = levelbehaivors[level]["sight"]
	attackrange = levelbehaivors[level]["range"]
	movementtype = levelbehaivors[level]["movementtype"]
	attackprojectile = levelbehaivors[level]["projectile"]
	slow = levelbehaivors[level]["slow"]
	cooldown = levelbehaivors[level]["cooldown"]
	$Body.texture = load("res://Sprites/Evolutioner" + str(level) + ".png")
	dead = false
