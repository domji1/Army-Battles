extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 2
var slow = 1.08
var distance
var sight = 250
var attackrange = 250
var HP = 3
var maxHP = 3
var scenepath = "res://Entities/Slotmachine.tscn"

func _ready():
	global_rotation_degrees = 0
	if player == 1:
		$Area2D.global_rotation_degrees = 0
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	else:
		$Area2D.global_rotation_degrees = 180
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/Domenikpickedthese/get-lucky.mp3"), tree_exited, 0)

func _physics_process(delta):
	if HP <= 0 and HP != -100:
		die()
	if player == 1:
		$Area2D.global_rotation_degrees = 0
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	else:
		$Area2D.global_rotation_degrees = 180
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
	if $Spawn.time_left == 0:
		movement()
		attack()
	move_and_slide()
	velocity /= slow
	for child in get_children():
		if child is Sprite2D:
			child.global_rotation_degrees = 0
func movement():
	distance = 100000
	sees = false
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player and global_position.distance_to(body.global_position) < attackrange:
				sees = true
	if sees == false and $Spawn.time_left == 0 and $Attack.time_left == 0:
		if player == 1:
			$Area2D.global_rotation_degrees = 0
		else:
			$Area2D.global_rotation_degrees = 180
	if $Attack.time_left == 0 and sees == false:
		velocity += Vector2(speed,0).rotated($Area2D.rotation)

func attack():
	distance = 100000
	sees = false
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				sees = true
				if global_position.distance_to(body.global_position) < attackrange:
					if global_position.distance_to(body.global_position) < distance:
						distance = global_position.distance_to(body.global_position)
						if $Attack.time_left == 0:
							$Attack.start(6)
							gamble()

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


func gamble():
	$AnimationPlayer.play("Gamble")
	var slot1 = randi_range(1,5)
	var slot2 = randi_range(1,5)
	var slot3 = randi_range(1,5)
	await get_tree().create_timer(0.2).timeout
	var lightnings = 0
	var stuns = 0
	var sevens = 0
	var shields = 0
	var fails = 0
	if slot1 == 1:
		$Slot1.texture = preload("res://Sprites/Lightningstrike.png")
		lightnings += 1
	elif slot1 == 2:
		$Slot1.texture = preload("res://Sprites/Iceslot.png")
		stuns += 1
	elif slot1 == 3:
		$Slot1.texture = preload("res://Sprites/Seven.png")
		sevens += 1
	elif slot1 == 4:
		$Slot1.texture = preload("res://Sprites/Shield.png")
		shields += 1
	elif slot1 == 5:
		$Slot1.texture = preload("res://Sprites/Failslot.png")
		fails += 1
	if slot2 == 1:
		$Slot2.texture = preload("res://Sprites/Lightningstrike.png")
		lightnings += 1
	elif slot2 == 2:
		$Slot2.texture = preload("res://Sprites/Iceslot.png")
		stuns += 1
	elif slot2 == 3:
		$Slot2.texture = preload("res://Sprites/Seven.png")
		sevens += 1
	elif slot2 == 4:
		$Slot2.texture = preload("res://Sprites/Shield.png")
		shields += 1
	elif slot2 == 5:
		$Slot2.texture = preload("res://Sprites/Failslot.png")
		fails += 1
		
	if slot3 == 1:
		$Slot3.texture = preload("res://Sprites/Lightningstrike.png")
		lightnings += 1
	elif slot3 == 2:
		$Slot3.texture = preload("res://Sprites/Iceslot.png")
		stuns += 1
	elif slot3 == 3:
		$Slot3.texture = preload("res://Sprites/Seven.png")
		sevens += 1
	elif slot3 == 4:
		$Slot3.texture = preload("res://Sprites/Shield.png")
		shields += 1
	elif slot3 == 5:
		$Slot3.texture = preload("res://Sprites/Failslot.png")
		fails += 1
	await get_tree().create_timer(0.5).timeout
	if lightnings == 3:
		for body in $Area2D.get_overlapping_bodies():
			if body.get("player"):
				if body.player != player:
					body.HP -= 1
					Manager.spawn("res://Effects/Lighthit.tscn",body.global_position,rotation_degrees,player)
	else:
		for i in lightnings:
			for body in $Area2D.get_overlapping_bodies():
				if body.get("player"):
					if body.player != player and global_position.distance_to(body.global_position) < attackrange and lightnings > 0:
						body.HP -= 1
						Manager.spawn("res://Effects/Lighthit.tscn",body.global_position,rotation_degrees,player)
						lightnings -= 1
	if stuns == 3:
		for body in $Area2D.get_overlapping_bodies():
			if body.get("player"):
				if body.player != player:
					body.get_node("Attack").start(body.get_node("Attack").time_left + 5)
					body.get_node("Spawn").start(body.get_node("Spawn").time_left + 5)
					if body.get_node("Attack2"):
						body.get_node("Attack2").start(body.get_node("Attack2").time_left + 5)
					body.velocity *= 0
					Manager.spawn("res://Effects/Frosthit.tscn",body.global_position,rotation_degrees,player)
	else:
		for i in stuns:
			var hitenemies = 0
			for body in $Area2D.get_overlapping_bodies():
				if body.get("player"):
					if body.player != player and global_position.distance_to(body.global_position) < attackrange and hitenemies < 5:
						hitenemies += 1
						body.get_node("Attack").start(body.get_node("Attack").time_left + 1)
						body.get_node("Spawn").start(body.get_node("Spawn").time_left + 1)
						if body.get_node("Attack2"):
							body.get_node("Attack2").start(body.get_node("Attack2").time_left + 1)
						body.velocity *= 0
						Manager.spawn("res://Effects/Frosthit.tscn",body.global_position,rotation_degrees,player)
	if sevens == 3:
		Manager.spawn("res://Entities/Bossmech.tscn",global_position + Vector2(30,0).rotated(randf() * 6.28),0,player)
	else:
		for i in sevens:
			Manager.spawn("res://Entities/Minion.tscn",global_position + Vector2(30,0).rotated(randf() * 6.28),0,player)
	if shields == 3:
		for body in $Area2D.get_overlapping_bodies():
			if body.is_in_group("Entity"):
				if body.player == player:
					Manager.spawn("res://Entities/Troopcarrage.tscn",body.global_position, $Area2D.rotation_degrees,player)
	else:
		for i in shields:
			Manager.spawn("res://Entities/Troopcarrage.tscn",global_position,0,player)
	await get_tree().create_timer(2).timeout
	$AnimationPlayer.play_backwards("Gamble")
