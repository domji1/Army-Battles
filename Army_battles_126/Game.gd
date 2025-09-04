extends Node2D
# mimick 3 minion 107

var gameover = false
var slowed = false
var steptocog = 0
var p1card = 0
var p2card = 0
var p1rarity = 0
var p2rarity = 0
var cards := {
	1: {
		"scene": "res://Cards/Healcard.tscn",
		"sprite": "res://Sprites/Healcard.png",
		"rarity": 1
	},
	2: {
		"scene": "res://Cards/Freezecard.tscn",
		"sprite": "res://Sprites/Freezecard.png",
		"rarity": 2
	},
	3: {
		"scene": "res://Cards/Damnationcard.tscn",
		"sprite": "res://Sprites/Damnationcard.png",
		"rarity": 4
	},
	4: {
		"scene": "res://Cards/Speedcard.tscn",
		"sprite": "res://Sprites/Speedcard.png",
		"rarity": 3
	},
	5: {
		"scene": "res://Cards/Whirlpoolcard.tscn",
		"sprite": "res://Sprites/Whirlpoolcard.png",
		"rarity": 2
	},
	6: {
		"scene": "res://Cards/Stonelockcard.tscn",
		"sprite": "res://Sprites/Stonelockcard.png",
		"rarity": 3
	},
	7: {
		"scene": "res://Cards/Randomchaoscard.tscn",
		"sprite": "res://Sprites/Randomchaoscard.png",
		"rarity": 4
	},
	8: {
		"scene": "res://Cards/Airsupportcard.tscn",
		"sprite": "res://Sprites/Airsupportcard.png",
		"rarity": 3
	},
	9: {
		"scene": "res://Cards/Clonecard.tscn",
		"sprite": "res://Sprites/Clonecard.png",
		"rarity": 4
	},
	10: {
		"scene": "res://Cards/Stonewallcard.tscn",
		"sprite": "res://Sprites/Stonewallcard.png",
		"rarity": 1
	},
	11: {
		"scene": "res://Cards/Plaguecard.tscn",
		"sprite": "res://Sprites/Plaguecard.png",
		"rarity": 2
	},
	12: {
		"scene": "res://Cards/Knockbackcard.tscn",
		"sprite": "res://Sprites/Knockbackcard.png",
		"rarity": 1
	},
}

var seconds: int = 0
signal win(winner: int)
var start_time = 0
var map_id := 0

func _ready():
	if Manager.botmode == 0:
		get_node("Botplayer").queue_free()
		var pew = load("res://Player.tscn")
		var Pew = pew.instantiate()
		Pew.global_position = Vector2(988,328)
		Pew.player = 2
		Pew.name = "Player2"
		Pew.top_level = true
		add_child(Pew)
	win.connect(StatisticsHandler.game_over)
	start_time = Time.get_unix_time_from_system()
	global_position *= 0
	Engine.max_fps = 60
	$Questspawn.start(randi_range(40,100))
	$Event.start(randi_range(40,100))
	var map = randi_range(1,10)
	map_id = map
	var bullet = load(str(str("res://Maps/Map") + str(map) + str(".tscn")))
	var Bullet = bullet.instantiate()
	Bullet.top_level = true
	add_child(Bullet)
	Manager.gamescale = 1 + randi_range(0,2) * 0.5
	$Scale.text = str(Manager.gamescale) + "x Scale"
	Manager.center = 576
	Manager.center *= Manager.gamescale
	for child in get_children():
		if child.get("scale") and (not child is CanvasLayer): #and not child.get("siegeselected"):
			child.scale *= Manager.gamescale
			child.global_position *= Manager.gamescale
		if child is Camera2D:
			child.zoom /= Manager.gamescale
	
	get_node("Map"+ str(map)+"/BG").scale /= Manager.gamescale
	get_node("Map"+ str(map)+"/BG").size *= Manager.gamescale
	#var a = load("res://Maps/Mapelements/Centerobelisk.tscn")
	#var A = a.instantiate()
	#A.global_position = Vector2(Manager.center,328 * Manager.gamescale)
	#A.top_level = true
	#add_child(A)
func _physics_process(delta):
	$Debug.text = "%sFPS %s" % [Engine.get_frames_per_second(), Manager.pretty_time(seconds)]
	AudioServer.playback_speed_scale = Engine.time_scale
	if Input.is_action_just_pressed("mute"):
		AudioServer.set_bus_mute(0, not AudioServer.is_bus_mute(0))
	if Input.is_action_just_pressed("open_statistics"):
		var stat = load("res://StatisticsScreen.tscn").instantiate()
		add_child(stat)
	if p1card == 0:
		$P1card.texture = preload("res://Sprites/Blankcard.png")
	else:
		$P1card.texture = load(cards[p1card].sprite)
	if p2card == 0:
		$P2card.texture = preload("res://Sprites/Blankcard.png")
	else:
		$P2card.texture = load(cards[p2card].sprite)
	$Nextcardin.text = str("Next card in ") + str(round($Nextcard.time_left))
	if Input.is_action_just_pressed("skip_song"):
		#$AudioStreamPlayer.seek(.01)
		$MusicPlayer.play_next()
		#print($AudioStreamPlayer.stream.get_playback_position())
	if Manager.questtask == 2 and Manager.p1deaths >= 20:
		get_tree().call_group("Questcreator","questcompleted2")
	if Manager.questtask == 2 and Manager.p2deaths >= 20:
		get_tree().call_group("Questcreator","questcompleted1")
		
	if Manager.p2HP <= 0 and gameover == false:
		win.emit(1)
		$GameOverTimer.start()
		gameover = true
		if Manager.cool:
			Manager.add_sound(load("res://Sounds/Important/Outro Song.mp3"), tree_exited, 12)
		$DeathScreen/AnimationPlayer.play("Redwin")
		
	if Manager.p1HP <= 0 and gameover == false:
		win.emit(2)
		$GameOverTimer.start()
		gameover = true
		if Manager.cool:
			Manager.add_sound(load("res://Sounds/Important/Outro Song.mp3"), tree_exited, 12)
			
		$DeathScreen/AnimationPlayer.play("Bluewin")
	if gameover:
		if Input.is_action_just_pressed("restart") and $GameOverTimer.time_left <= 0:
			Manager.restart.emit()
			$Questspawn.start(randi_range(40,100))
			$Event.start(randi_range(40,100))
			Manager.p1gold = 10
			Manager.currentevent = 0
			Manager.p1deaths = 0
			Manager.p2deaths = 0
			Manager.p2gold = 10
			Manager.p1HP = 10
			Manager.p2HP = 10
			Manager.p1cogs = 0
			Manager.p2cogs = 0
			steptocog = 0
			get_tree().call_group("Enemy","die")
			for sound in Manager.sounds:
				if is_instance_valid(sound):
					sound.queue_free()
			Manager.sounds = []
			Manager.gamescale = 1.0
			get_tree().change_scene_to_file("res://Game.tscn")
#	if Input.is_action_pressed("command") and $Antirage.time_left > 0 or Input.is_action_pressed("q") and $Antirage.time_left > 0:
#		OS.alert("Dude, take a break with the restarting. The game hasn't even started and you have already given up.", "Bing Bong")
	if slowed == true:
		$Timeeffect.show()
	else:
		$Timeeffect.hide()
	var sandybeenseen = false
	for body in $Timeslowfix.get_overlapping_bodies():
		if body.is_in_group("Sandevistanuser"):
			if body.speedy == true:
				sandybeenseen = true
	if sandybeenseen == false:
		_on_timetonormaltime_timeout()
	
func _on_timer_timeout():
	seconds += 1
	Manager.p1gold += 1
	Manager.p2gold += 1
	steptocog += 1
	if steptocog == 10:
		Manager.p1cogs += 1
		Manager.p2cogs += 1
		steptocog = 1
	$Timer.start()


func _on_leftgoal_body_entered(body):
	if body.is_in_group("Entity"):
		if body.is_in_group("turtle") and body.player == 2:
			$loselife.play()
			var bullet = preload("res://Effects/Lifeloss.tscn")
			var Bullet = bullet.instantiate()
			Bullet.global_position = Vector2(0,body.global_position.y)
			Bullet.global_rotation = global_rotation
			Bullet.top_level = true
			Bullet.player = 1
			Manager.restart.connect(Bullet.queue_free)
			get_parent().add_child(Bullet)
			body.queue_free()
			Manager.p1HP = 0
		if body.player == 2 and not body.get("isshield") and not body.get("isstonelock"):
			$loselife.play()
			var bullet = preload("res://Effects/Lifeloss.tscn")
			var Bullet = bullet.instantiate()
			Bullet.global_position = Vector2(0,body.global_position.y)
			Bullet.global_rotation = global_rotation
			Bullet.top_level = true
			Bullet.player = 1
			Manager.restart.connect(Bullet.queue_free)
			get_parent().add_child(Bullet)
			body.queue_free()
			Manager.p1HP -= 1
			if Manager.questtask == 1:
				get_tree().call_group("Questcreator","questcompleted2")


func _on_rightgoal_body_entered(body):
	if body.is_in_group("Entity"):
		if body.is_in_group("turtle") and body.player == 1:
			$loselife.play()
			var bullet = preload("res://Effects/Lifeloss.tscn")
			var Bullet = bullet.instantiate()
			Bullet.global_position = Vector2(1152 * Manager.gamescale,body.global_position.y)
			Bullet.global_rotation = global_rotation
			Bullet.top_level = true
			Manager.restart.connect(Bullet.queue_free)
			Bullet.player = 2
			get_parent().add_child(Bullet)
			body.queue_free()
			Manager.p2HP = 0
		if body.player == 1 and not body.get("isshield") and not body.scenepath == "res://Entities/Troopcarrage.tscn" and not body.get("isstonelock"):
			$loselife.play()
			var bullet = preload("res://Effects/Lifeloss.tscn")
			var Bullet = bullet.instantiate()
			Bullet.global_position = Vector2(1152 * Manager.gamescale,body.global_position.y)
			Bullet.global_rotation = global_rotation
			Bullet.top_level = true
			Bullet.player = 2
			Manager.restart.connect(Bullet.queue_free)
			get_parent().add_child(Bullet)
			body.queue_free()
			Manager.p2HP -= 1
			if Manager.questtask == 1:
				get_tree().call_group("Questcreator","questcompleted1")

func _on_questspawn_timeout() -> void:
	var bullet = preload("res://Quests/Questcreator.tscn")
	var Bullet = bullet.instantiate()
	Bullet.global_position = Vector2(Manager.center,330 * Manager.gamescale)
	Bullet.global_rotation = global_rotation
	Manager.restart.connect(Bullet.queue_free)
	Bullet.top_level = true
	add_child(Bullet)

func _on_event_timeout() -> void:
	$Event.start(randi_range(40,100))
	var event = randi_range(1,10)
	if event == 1:
		var bullet = preload("res://Events/Thunderstorm.tscn")
		var Bullet = bullet.instantiate()
		Bullet.global_position = Vector2(Manager.center,330 * Manager.gamescale)
		Bullet.global_rotation = global_rotation
		Bullet.top_level = true
		Manager.restart.connect(Bullet.queue_free)
		get_parent().add_child(Bullet)
	elif event == 2:
		var bullet = preload("res://Events/Speed.tscn")
		var Bullet = bullet.instantiate()
		Bullet.global_position = Vector2(Manager.center,330 * Manager.gamescale)
		Bullet.global_rotation = global_rotation
		Bullet.top_level = true
		Manager.restart.connect(Bullet.queue_free)
		get_parent().add_child(Bullet)
	elif event == 3:
		var bullet = preload("res://Events/Explosiondeath.tscn")
		var Bullet = bullet.instantiate()
		Bullet.global_position = Vector2(Manager.center,330 * Manager.gamescale)
		Bullet.global_rotation = global_rotation
		Manager.restart.connect(Bullet.queue_free)
		Bullet.top_level = true
		get_parent().add_child(Bullet)
	elif event == 4:
		var bullet = preload("res://Events/Moneygain.tscn")
		var Bullet = bullet.instantiate()
		Bullet.global_position = Vector2(Manager.center,330 * Manager.gamescale)
		Bullet.global_rotation = global_rotation
		Manager.restart.connect(Bullet.queue_free)
		Bullet.top_level = true
		get_parent().add_child(Bullet)
	elif event == 5:
		var bullet = preload("res://Events/Controllevent.tscn")
		var Bullet = bullet.instantiate()
		Bullet.global_position = Vector2(Manager.center,330 * Manager.gamescale)
		Bullet.global_rotation = global_rotation
		Manager.restart.connect(Bullet.queue_free)
		Bullet.top_level = true
		get_parent().add_child(Bullet)
	elif event == 6:
		var bullet = preload("res://Events/Turretevent.tscn")
		var Bullet = bullet.instantiate()
		Bullet.global_position = Vector2(Manager.center,330 * Manager.gamescale)
		Bullet.global_rotation = global_rotation
		Manager.restart.connect(Bullet.queue_free)
		Bullet.top_level = true
		get_parent().add_child(Bullet)
	elif event == 7:
		var bullet = preload("res://Events/Stoneevent.tscn")
		var Bullet = bullet.instantiate()
		Bullet.global_position = Vector2(Manager.center,330 * Manager.gamescale)
		Bullet.global_rotation = global_rotation
		Manager.restart.connect(Bullet.queue_free)
		Bullet.top_level = true
		get_parent().add_child(Bullet)
	elif event == 8:
		var bullet = preload("res://Events/Warpminesevent.tscn")
		var Bullet = bullet.instantiate()
		Bullet.global_position = Vector2(Manager.center,330 * Manager.gamescale)
		Bullet.global_rotation = global_rotation
		Manager.restart.connect(Bullet.queue_free)
		Bullet.top_level = true
		get_parent().add_child(Bullet)
	elif event == 9:
		var bullet = preload("res://Events/Minionraid.tscn")
		var Bullet = bullet.instantiate()
		Bullet.global_position = Vector2(Manager.center,330 * Manager.gamescale)
		Bullet.global_rotation = global_rotation
		Manager.restart.connect(Bullet.queue_free)
		Bullet.top_level = true
		get_parent().add_child(Bullet)
	elif event == 10:
		var bullet = preload("res://Events/Earthquakeevent.tscn")
		var Bullet = bullet.instantiate()
		Bullet.global_position = Vector2(Manager.center,330 * Manager.gamescale)
		Bullet.global_rotation = global_rotation
		Manager.restart.connect(Bullet.queue_free)
		Bullet.top_level = true
		get_parent().add_child(Bullet)

func _on_timetonormaltime_timeout() -> void:
	slowed = false
	Engine.time_scale = 1.0
	for body in $Timeslowfix.get_overlapping_areas():
		if body.is_in_group("Affectedbytime"):
			body.remove_from_group("Affectedbytime")
			body.speed *= 10.0

func timeslowactivate():
	slowed = true
	Engine.time_scale = 0.1
	get_node("Timetonormaltime").start(0.6)
	for body in $Timeslowfix.get_overlapping_areas():
		if body.get("speed") and not body.is_in_group("Affectedbytime"):
			body.add_to_group("Affectedbytime")
			body.speed /= 10.0

func _on_timeslowfix_area_entered(body: Area2D) -> void:
	if slowed == true:
		if body.get("speed") and not body.is_in_group("Affectedbytime"):
			body.speed /= 10.0
			body.add_to_group("Affectedbytime")

func _on_outofmap_body_entered(body: Node2D) -> void:
	if body.is_in_group("Entity"):
		if body.global_position.y < 9:
			body.global_position.y = 9
		else:
			body.global_position.y = 639

func _on_leftgoal_area_entered(area: Area2D) -> void:
	if area.is_in_group("Cannonball"):
		if area.player == 2:
			$loselife.play()
			var bullet = preload("res://Effects/Lifeloss.tscn")
			var Bullet = bullet.instantiate()
			Bullet.global_position = Vector2(0,area.position.y)
			Bullet.global_rotation = global_rotation
			Bullet.top_level = true
			Bullet.player = 1
			Manager.restart.connect(Bullet.queue_free)
			get_parent().add_child(Bullet)
			area.queue_free()
			Manager.p1HP -= 1

func _on_rightgoal_area_entered(area: Area2D) -> void:
	if area.is_in_group("Cannonball"):
		if area.player == 1:
			$loselife.play()
			var bullet = preload("res://Effects/Lifeloss.tscn")
			var Bullet = bullet.instantiate()
			Bullet.global_position = Vector2(1152 * Manager.gamescale,area.position.y)
			Bullet.global_rotation = global_rotation
			Bullet.top_level = true
			Bullet.player = 2
			Manager.restart.connect(Bullet.queue_free)
			get_parent().add_child(Bullet)
			area.queue_free()
			Manager.p2HP -= 1


func _on_nextcard_timeout() -> void:
	var rarity = randi_range(1,100)
	if rarity <= 35:
		p1rarity = 1
	elif rarity <= 65:
		p1rarity = 2
	elif rarity <= 85:
		p1rarity = 3
	else:
		p1rarity = 4
	rarity = randi_range(1,100)
	if rarity <= 35:
		p2rarity = 1
	elif rarity <= 65:
		p2rarity = 2
	elif rarity <= 85:
		p2rarity = 3
	else:
		p2rarity = 4
	p1card = randi_range(1, cards.size())
	p2card = randi_range(1, cards.size())
	while p1rarity != cards[p1card].rarity:
		p1card = randi_range(1, cards.size())
	while p2rarity != cards[p2card].rarity:
		p2card = randi_range(1, cards.size())
