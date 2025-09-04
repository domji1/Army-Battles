extends CharacterBody2D #Rest in peace

@export var player = 1
var sees = false
var speed = 2.9
var slow = 1.1
var distance
var sight = INF
var attackrange = 0
var HP = 1
var maxHP = 1
var scenepath = "res://Entities/Tactitian.tscn"
var affectedunits = []
var teamunits = []
var speedmodifier = 100000.0
var lowestrange
var thurthestlowrange
func _ready():
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/Demenik is dung/yeah-this-is-big-brain-time-clip.mp3"), tree_exited, 0, 0, true)
	if player == 1:
		global_rotation_degrees = 0
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	#	global_position = Vector2(52,328)
	else:
		global_rotation_degrees = 180
	#	global_position = Vector2(1088,328)
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
	check_for_clones()
	call_deferred("enablecollision")
func _physics_process(delta):
	if HP <= 0 and HP != -100:
		die()
	if player == 1:
		global_rotation_degrees = 0
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
	if $Spawn.time_left == 0:
		movement()
	attack()
	move_and_slide()
	velocity /= slow
func movement() -> void:
	distance = INF
	sees = false

func attack():
	var unitstoremove = []
	for unit in affectedunits:
		if is_instance_valid(unit):
			unitstoremove.append(unit)
	for unit in unitstoremove:
		if is_instance_valid(unit):
			freeunit(unit)
		else:
			affectedunits.remove_at(affectedunits.find(unit))
	teamunits = []
	for body in $Area2D.get_overlapping_bodies():
		if body.is_in_group("Entity"):
			if body.player == player and body.scenepath != "res://Entities/Tactitian.tscn":
				teamunits.append(body)
	thurthestlowrange = null
	lowestrange = INF
	for unit in teamunits: # this does that we know what unit is the thurthest to the right or left with lowest range
		if thurthestlowrange == null:
			thurthestlowrange = unit
			lowestrange = unit.attackrange
		if player == 1:
			if unit.attackrange < thurthestlowrange.attackrange or unit.attackrange <= thurthestlowrange.attackrange and unit.global_position.x > thurthestlowrange.global_position.x:
				lowestrange = unit.attackrange
				thurthestlowrange = unit
		if player == 2:
			if unit.attackrange < thurthestlowrange.attackrange or unit.attackrange <= thurthestlowrange.attackrange and unit.global_position.x < thurthestlowrange.global_position.x:
				lowestrange = unit.attackrange
				thurthestlowrange = unit
	for unit in teamunits: #this does the formation of ranged in the back and melee in the front
		if unit.attackrange > lowestrange and unit.global_position.x > thurthestlowrange.global_position.x and player == 1:
			addunit(unit)
			unit.global_rotation_degrees = 180
		if unit.attackrange > lowestrange and unit.global_position.x < thurthestlowrange.global_position.x and player == 2:
			addunit(unit)
			unit.global_rotation_degrees = 0
	for unit in teamunits: #makes the units run through the finish line at the end
		if unit.global_position.x > 988 and player == 1:
			addunit(unit)
			unit.global_rotation_degrees = 0
		if unit.global_position.x < 152 and player == 2:
			addunit(unit)
			unit.global_rotation_degrees = 180
	for unit in affectedunits:
		if is_instance_valid(unit):
			if unit.get_node("Spawn").time_left == 0:
				unit.velocity += Vector2(unit.speed * speedmodifier,0).rotated(unit.rotation)
func die():
	if is_in_group("Bomb") and not is_in_group("Cursed"):
		Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
	if is_in_group("Bomb"):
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

func _exit_tree() -> void:
	var unitstoremove = []
	for unit in affectedunits:
		if is_instance_valid(unit):
			unitstoremove.append(unit)
	for unit in unitstoremove:
		if is_instance_valid(unit):
			freeunit(unit)

func addunit(unit):
	if not affectedunits.has(unit):
		affectedunits.append(unit)
		unit.speed /= speedmodifier

func freeunit(unit):
	if is_instance_valid(unit):
		unit.speed *= speedmodifier
	affectedunits.remove_at(affectedunits.find(unit))

func check_for_clones():
	for child in get_parent().get_children():
		if child.is_in_group("Entity"):
			if child.scenepath == scenepath and child != self and child.player == player:
				queue_free()
				if player == 1:
					Manager.p1gold += 14
				else:
					Manager.p2gold += 14

func enablecollision():
	$CollisionShape2D.disabled = false
