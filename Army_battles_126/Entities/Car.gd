extends CharacterBody2D # cost 15

@export var player = 1
var sees = false
var speed = 10
var slow = 1.07
var distance
var sight = INF
var attackrange = 150
var HP = 20
var maxHP = 20
var scenepath = "res://Entities/Car.tscn"
var passengers = []

func _ready():
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)
	
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/New Wave/gas-gas-gaslqshort.mp3"), tree_exited, 10, 0, true)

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
	passengering()
	move_and_slide()
	velocity /= slow

func movement():
	if passengers.size() == 10:
		if global_position.x < 200 * Manager.gamescale:
			global_rotation_degrees = 0
		if global_position.x > (Manager.center * 2 -200 * Manager.gamescale):
			global_rotation_degrees = 180
		if global_position.y < 30 * Manager.gamescale:
			global_rotation_degrees = 90
		elif global_position.y > 593 * Manager.gamescale:
			global_rotation_degrees = -90
	else:
		distance = 100000
		sees = false
		for body in $Area2D.get_overlapping_bodies():
			if body.is_in_group("Entity"):
				if body.player == player and not body.is_in_group("Incar"):
					sees = true
					if global_position.distance_to(body.global_position) < distance:
						distance = global_position.distance_to(body.global_position)
						look_at(body.global_position)
	velocity += Vector2(speed,0).rotated(rotation)
func attack():
	pass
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
	$Attack2.start(2)
	global_rotation_degrees = randi_range(1,360)


func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body.is_in_group("Entity"):
		if body.player == player and not body.is_in_group("Incar") and passengers.size() < 10:
			body.add_to_group("Incar")
			passengers.append(body)

func passengering():
	var toremove = []
	for passenger in passengers:
		if not is_instance_valid(passenger):
			toremove.append(passenger)
	for delete in toremove:
		passengers.erase(delete)
	var passengernumber = 0
	for passenger in passengers:
		passengernumber += 1
		passenger.velocity *= 0
		passenger.global_position = get_node(str(passengernumber)).global_position
	
