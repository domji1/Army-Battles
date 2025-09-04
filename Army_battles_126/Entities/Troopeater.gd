extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 5.5
var slow = 1.08
var distance
var sight = 200
var attackrange = 50
var HP = 3
var maxHP = 3
var scenepath = "res://Entities/Troopeater.tscn"
var eatentroops = []
var eatenHP = []

func _ready():
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/Important/nooo.mp3"), tree_exited, 24)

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
	if $Attack.time_left == 0:
		$Area2D2/CollisionShape2D.scale = Vector2(2,2)
	else:
		$Area2D2/CollisionShape2D.scale = Vector2(0,0)
	move_and_slide()
	velocity /= slow

func movement():
	distance = 100000
	sees = false
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player and body.get("scenepath") and not body.is_in_group("Troopeater"):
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
	velocity += Vector2(speed,0).rotated(rotation)

func die():
	if is_in_group("Bomb") and not is_in_group("Cursed"):
		Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
	if is_in_group("Webbed"):
		var removeweb = true
		remove_from_group("Webbed")
	for i in eatentroops.size():
		if player == 1:
			if eatentroops.size() >= i + 1:
				Manager.spawn(eatentroops[i],Vector2(global_position.x + randf_range(-20,20),global_position.y + randf_range(-20,20)),rotation_degrees,2,null,eatenHP[i])
		else:
			if eatentroops.size() >= i + 1:
				Manager.spawn(eatentroops[i],Vector2(global_position.x + randf_range(-20,20),global_position.y + randf_range(-20,20)),rotation_degrees,1,null,eatenHP[i])
	if Manager.questtask == 2:
		if player == 1:
			Manager.p1deaths += 1
		else:
			Manager.p2deaths += 1
	if is_in_group("Cursed"):
		eatentroops = []
		eatenHP = []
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


func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body.get("player"):
		if body.player != player and not body.is_in_group("Fortress") and not body.is_in_group("Troopeater") and $Attack.time_left == 0:
			if body.get("scenepath"):
				eatentroops.append(body.scenepath)
				if body.HP > 0:
					eatenHP.append(body.HP)
				body.scenepath = ""
				body.queue_free()
				body.HP = -100
				$Attack.start(0.075)
