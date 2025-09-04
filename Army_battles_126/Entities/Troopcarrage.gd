extends CharacterBody2D

@export var player = 1
var speed = 8
var slow = 1.07
var HP = 1
var maxHP = 1
var shielddown = false
var shieldorb = true
var scenepath = "res://Entities/Troopcarrage.tscn"
var attached = false
var distance

func _ready():
	$Sprite2D.visible = true
	$Shieldcircle/Sprite2D.visible = false
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/Important/thick-of-it-brainrot.mp3"), tree_exited, 5)
	
	if player == 1:
		$Shieldcircle.player = 1
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		$Shieldcircle.player = 2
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
	movement()
	if attached == false:
		move_and_slide()
		velocity /= slow
func movement():
	if player == 1 and attached == false:
		global_rotation_degrees = 0
	if player == 2 and attached == false:
		global_rotation_degrees = 180
	if attached == false:
		distance = INF
		for body in $Sight.get_overlapping_bodies():
			if body.is_in_group("Entity"):
				if body.player == player and body.scenepath != "res://Entities/Troopcarrage.tscn":
					if global_position.distance_to(body.global_position) < distance:
						look_at(body.global_position)
						distance = global_position.distance_to(body.global_position) 
	if $Spawn.time_left == 0 and attached == false:
		velocity += Vector2(speed,0).rotated(rotation)

func die():
	if is_in_group("Bomb") and not is_in_group("Cursed"):
		Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
	attached = false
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
	if body.get("player") and not body.get("isshield") and not body.is_in_group("Fortress"):
		if attached == false and body.player == player and body.scenepath != "res://Entities/Troopcarrage.tscn" and not body.get("isshield") and not body.is_in_group("Fortress"):
			$Sprite2D.visible = false
			$CollisionShape2D.disabled = true
			$Shieldcircle/Sprite2D.visible = true
			body.HP += 5
			body.maxHP += 5
			attached = true
			velocity *= 0
			top_level = false
			reparent(body)
			global_position = body.global_position
			
