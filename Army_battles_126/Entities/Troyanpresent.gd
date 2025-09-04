extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 3.5
var slow = 1.08
var distance
var sight = 200
var attackrange = 50
var HP = 11
var maxHP = 11
var scenepath = "res://Entities/Troyanpresent.tscn"

func _ready():
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/Domenikpickedthese/vlc-record-2019-11-12-22h23m57s-videoplayback.mp3"), tree_exited, 10, 0, true)
	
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
	move_and_slide()
	velocity /= slow
func movement():
	if player == 1:
		global_rotation_degrees = 0
	else:
		global_rotation_degrees = 180
	velocity += Vector2(speed,0).rotated(rotation)

func die():
	for i in 5:
		Manager.spawn("res://Entities/Elf.tscn",global_position + Vector2(randf_range(-20,20),randf_range(-20,20)),0,player)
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
