extends StaticBody2D

var HP = 1
var maxHP = 1
@export var player = 1
var velocity = Vector2(0,0)
var isshield
var distance
var attackrange = 200
var attackspeed = 2.5
func _ready() -> void:
	Manager.add_sound(load("res://Sounds/No/not-like-us-sting.mp3"), tree_exited, 20)
	if player == 1:
		$Sprite2D.modulate = Color(1.2, 0, 0)
	else:
		$Sprite2D.modulate = Color(0, 0, 1.2)
		global_rotation_degrees = 180

func _physics_process(delta: float) -> void:
	if HP <= 0 and HP != -100:
		if is_in_group("Bomb"):
			Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
		queue_free()
	if $Attack.time_left == 0:
		attack()

func attack():
	distance = 100000
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				if global_position.distance_to(body.global_position) < attackrange:
					if $Attack.time_left == 0:
						$Attack.start(attackspeed)
						var line := Line2D.new()
						line.width = 5
						line.modulate = $Sprite2D.modulate
						get_parent().add_child(line)
						line.add_point($Marker2D.global_position)
						line.add_point(body.global_position)
						var tween := get_tree().create_tween()
						tween.tween_property(line, "width", 0, 0.4)# regular firing if there is someone close
						tween.finished.connect(line.queue_free)
						body.HP -= 1
						return # so that code is saved and the rest isnt needed
	var closestpoint = global_position
	var sameunits = []
	var unitsclosetoenemie = []
	var alreadyusedunits = []
	var enemiesinrange = [] #these have to be actual enemies not only their positions the enemies are in range of a unit not the death star
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player == player and body.is_in_group("Entity"):
				sameunits.append(body.global_position) # what friendly units are there? so where are they
	for body in $Area2D.get_overlapping_bodies(): # checking what friendly units are close enough to enemies
		if body.get("player"):
			if body.player != player:
				for i in sameunits:
					if body.global_position.distance_to(i) < attackrange:
						unitsclosetoenemie.append(i)
						enemiesinrange.append(body)
	var shouldloop = true
	var continuefrom = Vector2.ZERO
	var hitunit = null
	var involvedunits = []
	
	while shouldloop:
		shouldloop = false
		for besttroop in unitsclosetoenemie:
			for newchain in sameunits:
				if continuefrom == Vector2.ZERO:
					if besttroop.distance_to(newchain) < attackrange and besttroop != newchain and not newchain in alreadyusedunits:
						alreadyusedunits.append(besttroop)
						alreadyusedunits.append(newchain)
						shouldloop = true
						continuefrom = newchain
						hitunit = enemiesinrange[unitsclosetoenemie.find(besttroop)]
						involvedunits.append(besttroop)
					if besttroop.distance_to(global_position) < attackrange:
						involvedunits = [besttroop]
						shoot(involvedunits,hitunit)
					elif besttroop.distance_to(newchain) < attackrange and besttroop != newchain and not newchain in alreadyusedunits:
						alreadyusedunits.append(besttroop)
						alreadyusedunits.append(newchain)
						shouldloop = true
						continuefrom = newchain
						hitunit = enemiesinrange[unitsclosetoenemie.find(besttroop)]
						involvedunits.append(besttroop)
				else:
					if continuefrom.distance_to(global_position) < attackrange:
						shoot(involvedunits,hitunit)
					if continuefrom.distance_to(newchain) < attackrange and continuefrom != newchain and not newchain in alreadyusedunits:
						alreadyusedunits.append(continuefrom)
						shouldloop = true
						continuefrom = newchain
						involvedunits.append(continuefrom)
						#alreadyusedunits.append(continuefrom)

func delete():
	pass

func shoot(points, hitunit):
	if $Attack.time_left == 0 and is_instance_valid(hitunit):
		if hitunit.HP > 0:
			$Attack.start(attackspeed)
			var line := Line2D.new()
			line.width = 5
			line.modulate = $Sprite2D.modulate
			get_parent().add_child(line)
			line.add_point(hitunit.global_position)
			for i in points:
				line.add_point(i)
			hitunit.HP -= 1
			line.add_point($Marker2D.global_position)
			var tween := get_tree().create_tween()
			tween.tween_property(line, "width", 0, 0.4)# regular firing if there is someone close
			tween.finished.connect(line.queue_free)
