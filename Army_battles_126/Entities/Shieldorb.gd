extends CharacterBody2D

@export var player = 1
var speed = 5
var slow = 1.08
var HP = 1
var maxHP = 1
var shielddown = false
var shieldorb = true
var scenepath = "res://Entities/Shieldorb.tscn"
var attackrange = 0
func _ready():
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/Important/rizz-sounds.mp3"), tree_exited, 5)
	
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
	if $Shieldcircle.HP <= 0 and shielddown == false:
		$Shieldcircle.hide()
		shielddown = true
		$Shieldcircle/CollisionShape2D.disabled = true
		$Shieldbrakes.play_new()
	if $Shieldcircle.HP > 0 and shielddown == true:
		$Shieldcircle.show()
		shielddown = false
		$Shieldcircle/CollisionShape2D.disabled = false
		$Shieldup.play_new()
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
	if $Spawn.time_left == 0:
		if player == 1 and $Shieldcircle.HP < $Shieldcircle.maxHP / 2:
			global_rotation_degrees = 180
		elif player == 1:
			global_rotation_degrees = 0
		if player == 2 and $Shieldcircle.HP < $Shieldcircle.maxHP / 2:
			global_rotation_degrees = 0
		elif player == 2:
			global_rotation_degrees = 180
	velocity += Vector2(speed,0).rotated(rotation)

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

func _on_attack_timeout():
	if $Shieldcircle.HP < $Shieldcircle.maxHP:
		$Shieldcircle.HP += 1
		Manager.spawn("res://Effects/Plushealth.tscn",global_position,rotation_degrees,player)
	$Attack.start(1.5)
