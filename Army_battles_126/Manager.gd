extends Node

const day_names: Array = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]

var p1gold = 10
var p2gold = 10
var p1cogs = 0
var p2cogs = 0
var p1HP = 10
var p2HP = 10
var questreward = 0 # 1 is gold 2 is Life 3 is units
var questtask = 0 #1 is get one over the finish line 2 is get 20 kills 3 is destroy enemy base
var questrewardamount = 0
var p1deaths = 0
var p2deaths = 0
var currentevent = 0 #explosiondeath is 1. only relevent events are tracked
var cool := true
var sounds: Array[AudioStreamPlayer] = [] ## Array of all active meme sounds
var botmode = 0
var gamescale = 1.5
var center = 576
#0 is normal, 1 is vs bot and 2 is bot battle

signal restart

func spawn(scene, position, rotation : int, player, parent = null, HP = null, eaten = null,firer = null):
	var bullet = load(str(scene))
	if bullet != null:
		var Bullet = bullet.instantiate()
		Bullet.global_position = position
		Bullet.global_rotation_degrees = rotation
		Bullet.player = player
		if eaten != null:
			Bullet.eatentroop = eaten
		if firer != null:
			Bullet.firer = firer
		Bullet.top_level = true
		if HP != null:
			Bullet.HP = HP
		restart.connect(Bullet.queue_free)
		if parent:
			parent.add_child(Bullet)
		else:
			get_parent().add_child(Bullet)
	else:
		push_error("You are dumm what doing stop it this scene path dpesnt seem to exist you idiot")

func add_sound(stream: AudioStream, destroy_signal: Signal, volume_db := 0.0, pitch_scale := 0.0, infinite := false) -> void: ## Creates a new sound and adds it to the active sounds
	#return
	var aud := AudioStreamPlayer.new()
	aud.volume_db = volume_db * .3
	aud.stream = stream
	aud.pitch_scale = pitch_scale
	aud.autoplay = true
	destroy_signal.connect(aud.queue_free)
	if not infinite:
		aud.finished.connect(remove_sound.bind(aud))
	add_child(aud)
	sounds.append(aud)

func remove_sound(sound: AudioStreamPlayer) -> void: ## Removes a song from the active sound array
	if sounds.find(sound) != -1:
		sounds.erase(sound)
	if is_instance_valid(sound):
		sound.queue_free()
	
func slowtime():
	get_tree().current_scene.timeslowactivate()

func get_other_player(id: int) -> int:
	if id == 1:
		return 2
	
	else:
		return 1

func pretty_time(time: int) -> String:
	var days := 0
	var hours := 0
	var minutes := 0
	
	while time >= 86400:
		days += 1
		time -= 86400
	
	while time >= 3600:
		hours += 1
		time -= 3600
	
	while time >= 60:
		minutes += 1
		time -= 60
	
	var result := ""
	
	if days > 0:
		result += str(days, "d  ")
	
	if hours > 0:
		result += str(hours, "h  ")
	
	if minutes > 0:
		result += str(minutes, "m  ")
	
	if time > 0:
		result += str(time, "s")
	
	return result

static func pretty_data_unix(unix_time: int) -> String:
	var time_dict: Dictionary = Time.get_datetime_dict_from_unix_time(unix_time)  #year, month, day, weekday, hour, minute, and second
	
	return "%s:%s:%s         %s  %s.%s.%s" % [time_dict["hour"], time_dict["minute"], time_dict["second"], day_names[time_dict["weekday"] - 1], time_dict["day"], time_dict["month"], time_dict["year"]]
