extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 2.5
var slow = 1.08
var distance
var sight = 200
var attackrange = 150
var HP = 40
var maxHP = 40
var scenepath = "res://Entities/Patrolturtle.tscn"

func _ready():
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)
	
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/Demenik is dung/thanos-beatbox-solo-cartoon-beatbox-battles-audiotrimmer.mp3"), tree_exited, 0)

func _physics_process(delta):
	if HP <= 0 and HP != -100:
		die()
	if player == 1:
		modulate = Color(1, 0.5, 0.5)
	else:
		modulate = Color(0.5, 0.5, 1)
	if $Spawn.time_left == 0:
		movement()
		attack()
	move_and_slide()
	velocity /= slow
func movement():
	if (player == 1 and global_position.x > Manager.center) or (player == 2 and global_position.x < Manager.center):
		if player == 1:
			global_rotation_degrees = 180
		else:
			global_rotation_degrees = 0
	if (player == 1 and global_position.x < 100*Manager.gamescale) or (player == 2 and global_position.x > (Manager.center * 2 -100*Manager.gamescale)):
		if player == 1:
			global_rotation_degrees = 0
		else:
			global_rotation_degrees = 180
	if global_position.y < 30*Manager.gamescale:
		global_rotation_degrees = 90
	elif global_position.y > 593*Manager.gamescale:
		global_rotation_degrees = -90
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
						look_at(body.global_position)
						$Attack.start(1.2)
						Manager.spawn("res://Projectiles/Piercinglaser.tscn",global_position,rotation_degrees,player)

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


func _on_attack_2_timeout() -> void:
	$Attack2.start(5)
	if $Attack.time_left == 0:
		global_rotation_degrees = randi_range(1,360)
