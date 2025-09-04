extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 7.5
var slow = 1.1
var distance
var HP = 1
var maxHP = 1
var summon = false
var summontime = 15
var scenepath = "res://Entities/Mysteryegg.tscn"
var attackrange = INF
func _ready() -> void:
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/Demenik is dung/pewdiepie-yolo.mp3"), tree_exited, -5, 0, true)
	if player == 1:
		modulate = Color(1, 0.5, 0.5)
	else:
		modulate = Color(0.5, 0.5, 1)

func _physics_process(delta):
	$Node2D.global_rotation_degrees = 0
	global_rotation_degrees = 0
	if HP <= 0 and HP != -100:
		die()
	if player == 1:
		modulate = Color(1, 0.5, 0.5)
	else:
		modulate = Color(0.5, 0.5, 1)
	if $Spawn.time_left == 0:
		movement(delta)
		attack()
	if summon == true:
		$Node2D/Label.text = str(round(100 - $Attack.time_left * 100 / summontime))
	elif $Node2D/Label.text != "":
		$Node2D/Label.text = str("")
	if (global_position.x < Manager.center - (110 * Manager.gamescale) and player == 1) or (global_position.x > Manager.center + (110 * Manager.gamescale) and player == 2):
		if summon == true:
			summon = false
			$Attack.start(0.1)
	move_and_slide()
	velocity /= slow
func movement(delta):
	if summon == false:
		if player == 1:
			velocity += Vector2(speed,0)
		else:
			velocity += Vector2(-speed,0)
func attack():
	if player == 1 and global_position.x > Manager.center - (120 *Manager.gamescale) and $Attack.time_left == 0:
		$Attack.start(summontime)
		summon = true
	if player == 2 and global_position.x < Manager.center + (120*Manager.gamescale) and $Attack.time_left == 0:
		$Attack.start(summontime)
		summon = true
		velocity *= 0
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
		summon = false
		$Attack.start(0.1)
	else:
		if Manager.currentevent == 1:
			Manager.spawn("res://Events/Explodeondeath.tscn",global_position,rotation_degrees,player)
		queue_free()


func _on_attack_timeout() -> void:
	if summon == true:
		var folder_path = "res://Entities/"
		var dir = DirAccess.open(folder_path)
		if dir == null:
			return
		var scenes = []
		for file_name in dir.get_files():
			if file_name.ends_with(".tscn") or file_name.ends_with(".scn"):
				scenes.append(folder_path + file_name)
		if scenes.size() == 0:
			pass
		else:
			randomize()  # Seed the RNG
			var random_scene = scenes[randi() % scenes.size()]
			Manager.spawn(random_scene,global_position,rotation_degrees,player)
			queue_free()
