extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 5.0
var slow = 1.08
var distance
var sight = 300
var attackrange = 50
var HP = 3
var maxHP = 3
var dashrange = 150
var scenepath = "res://Entities/Sandevistanuser.tscn"
var attackspeed = 0.475
var speedy = false

func _ready():
	if Manager.cool == true:
		Manager.add_sound(load("res://Sounds/Newseasonofsounds/hd-stardust-crusaders-za-warudo_1.mp3"), tree_exited, 40)
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)

func _physics_process(delta):
	$CPUParticles2D.angle_min = -global_rotation_degrees
	$CPUParticles2D.angle_max = -global_rotation_degrees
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
		timeslow()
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
		if is_instance_valid(body) and body.has_method("get"):
			if body.get("player"):
				if body.player != player:
					sees = true
					if global_position.distance_to(body.global_position) < attackrange:
						if global_position.distance_to(body.global_position) < distance:
							look_at(body.global_position)
							distance = global_position.distance_to(body.global_position)
							if $Attack.time_left == 0:
								$Attack.start(attackspeed)
								$Punch.play_new()
								Manager.spawn("res://Projectiles/Cyberslash.tscn",global_position+ Vector2(30,0).rotated(rotation),rotation_degrees,player)

func timeslow():
	distance = 100000
	sees = false
	for body in $Area2D.get_overlapping_bodies():
		if is_instance_valid(body) and body.has_method("get"):
			if body.get("player"):
				if body.player != player:
					sees = true
					if global_position.distance_to(body.global_position) < dashrange:
						if global_position.distance_to(body.global_position) < distance:
							look_at(body.global_position)
							distance = global_position.distance_to(body.global_position)
							if $Attack2.time_left == 0:
								Manager.add_sound(load("res://Sounds/Dasher/slow-motion-sound-effect.mp3"), tree_exited, 0)
								$Attack2.start(0.6+3.6)#0.6 is time where time is slowed
								$Dashsound.play_new()
								speed *= 10.0
								attackspeed /= 10.0
								$Attack.start(0.05)
								$CPUParticles2D.emitting = true
								$CPUParticles2D.visible = true
								Manager.slowtime()
								speedy = true
								await get_tree().create_timer(0.6).timeout
								speed /= 10
								speedy = false
								$CPUParticles2D.emitting = false
								$CPUParticles2D.visible = false
								$CPUParticles2D.restart()
								attackspeed *= 10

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
