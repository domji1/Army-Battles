extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 5
var slow = 1.08
var distance
var sight = 200
var attackrange = 50
var HP = 1
var maxHP = 1
var scenepath = ""
var eatentroop = "res://Cards/Stonelock.tscn"
var troopscenepath = ""
var eatenHP = 0
var isstonelock = true

func _ready():
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)
	if is_instance_valid(eatentroop):
		eatentroop.queue_free()
		eatenHP = eatentroop.HP
		eatentroop.HP = -100
		troopscenepath = eatentroop.scenepath
		eatentroop.scenepath = ""


func _physics_process(delta):
	if HP <= 0 and HP != -100:
		die()
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)
	move_and_slide()
	velocity /= slow

func die():
	if is_in_group("Bomb") and not is_in_group("Cursed"):
		Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
	if is_in_group("Webbed"):
		var removeweb = true
		remove_from_group("Webbed")
	if player == 1:
		Manager.spawn(troopscenepath,global_position,rotation_degrees,2,null,eatenHP)
	else:
		Manager.spawn(troopscenepath,global_position,rotation_degrees,1,null,eatenHP)
	if Manager.questtask == 2:
		if player == 1:
			Manager.p1deaths += 1
		else:
			Manager.p2deaths += 1
	if is_in_group("Cursed"):
		eatentroop = ""
		eatenHP = 0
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
