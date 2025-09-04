extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 5
var slow = 1.08
var distance
var sight = 200
var attackrange = 50
var HP = 2
var maxHP = 2
var scenepath = "res://Entities/Swordspinner.tscn"
var swordrot = 0
func _ready():
	if player == 1:
		swordrot = 0
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		swordrot = 180
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)
	
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/New Wave/sao-log-in-screen2.mp3"), tree_exited, 44)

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
	$Sword.global_rotation_degrees = swordrot
	velocity /= slow
	if $Attack.time_left == 0:
		$Sword/Area2D.scale = Vector2(1,1)
	else:
		$Sword/Area2D.scale *= 0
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
	if $Attack.time_left == 0 and distance > 72:
		velocity += Vector2(speed,0).rotated(rotation)

func attack():
	if $Attack.time_left == 0:
		if player == 1:
			swordrot += 720 / 60 * Engine.time_scale
		else:
			swordrot -= 720 / 60 * Engine.time_scale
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


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.get("player"):
		if body.player != player:
			body.HP -= 1
