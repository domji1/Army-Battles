extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 5
var slow = 1.08
var distance
var sight = 300
var attackrange = 150
var HP = 1
var maxHP = 1
var scenepath = "res://Entities/Chargeballshooter.tscn"
var chargedamount = 0

func _ready():
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/Demenik is dung/kamehameha.swf.mp3"), tree_exited, 0)
	$Attack.start(1)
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
	move_and_slide()
	velocity /= slow
	if chargedamount > 0:
		$Chargeshot.scale = Vector2(0.3 + chargedamount * 0.2, 0.3 + chargedamount * 0.2)
	else:
		$Chargeshot.scale *= 0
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
	if chargedamount > 0:
		velocity += Vector2(speed,0).rotated(rotation)
	else:
		velocity -= Vector2(speed/3,0).rotated(rotation)


func attack():
	distance = 100000
	sees = false
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				sees = true
				if global_position.distance_to(body.global_position) < attackrange:
					if chargedamount > 0:
						Manager.spawn("res://Projectiles/Chargeballshot.tscn",$Marker2D.global_position,rotation_degrees,player,null,chargedamount)
						chargedamount = 0
						$Shoot.play_new()
						$Attack.start(2.5)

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


func _on_attack_timeout() -> void:
	$Attack.start(2)
	if chargedamount < 5:
		chargedamount += 1
