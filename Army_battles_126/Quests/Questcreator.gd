extends Node2D

var tasktext = str("")
var rewardtext = str("")
var isbank = false

func _ready() -> void:
	scale *= Manager.gamescale
	Manager.p1deaths = 0
	Manager.p2deaths = 0
	Manager.add_sound(load("res://Sounds/Important/nfl.mp3"), tree_exited, -20)
	Manager.questtask = randi_range(1,3)
	Manager.questreward = randi_range(1,20)
	if randi_range(1,5) == 1:
		Manager.questreward = 6
	if Manager.questtask == 1:
		tasktext = str("Get one of your units to the enemy line")
	if Manager.questtask == 2:
		tasktext = str("Kill 20 Enemy troops")
		var bullet = preload("res://Quests/Killsleft.tscn")
		var Bullet = bullet.instantiate()
		Bullet.global_position = Vector2(400,60)
		Bullet.top_level = true
		Bullet.player = 1
		add_child(Bullet)
		bullet = preload("res://Quests/Killsleft.tscn")
		Bullet = bullet.instantiate()
		Bullet.global_position = Vector2(740,60)
		Bullet.player = 2
		Bullet.top_level = true
		add_child(Bullet)
	if Manager.questtask == 3:
		tasktext = str("Destroy the enemy fortress")
		Manager.spawn("res://Quests/Fortress.tscn",Vector2(Manager.center - (418*Manager.gamescale), 328*Manager.gamescale),0,1)
		Manager.spawn("res://Quests/Fortress.tscn",Vector2(Manager.center + (418*Manager.gamescale), 328*Manager.gamescale),0,2)
	if Manager.questreward == 1:
		Manager.questrewardamount = randi_range(10,20)
		rewardtext = str("gain ") + str(Manager.questrewardamount) + str(" gold")
	elif Manager.questreward == 2:
		Manager.questrewardamount = randi_range(2,4)
		rewardtext = str("gain ") + str(Manager.questrewardamount) + str(" HP")
	elif Manager.questreward == 3:
		rewardtext = str("get two Robots")
	elif Manager.questreward == 4:
		rewardtext = str("get three snipers")
	elif Manager.questreward == 5:
		rewardtext = str("get one millionaire and two hunters")
	elif Manager.questreward == 6:
		rewardtext = str("get a bank that generates money over time")
	elif Manager.questreward == 7:
		rewardtext = str("get a turtle")
	elif Manager.questreward == 8:
		rewardtext = str("get a turretplacer")
	elif Manager.questreward == 9:
		rewardtext = str("get a tank")
	elif Manager.questreward == 10:
		rewardtext = str("get ten sprinters")
	elif Manager.questreward == 11:
		rewardtext = str("get a demon")
	elif Manager.questreward == 12:
		rewardtext = str("get five icemages")
	elif Manager.questreward == 13:
		rewardtext = str("get a controller and two speardudes")
	elif Manager.questreward == 14:
		rewardtext = str("get a zombie and two skeletons")
	elif Manager.questreward == 15:
		rewardtext = str("get a claymonster and two healers")
	elif Manager.questreward == 16:
		rewardtext = str("get two chargeballshooters and two shieldorbs")
	elif Manager.questreward == 17:
		rewardtext = str("get five jedi padavans")
	elif Manager.questreward == 18:
		rewardtext = str("get two vampires and three spiders")
	elif Manager.questreward == 19:
		rewardtext = str("get five moles")
	elif Manager.questreward == 20:
		rewardtext = str("get a powerfull boss")
	$Label.text = tasktext + str(" to ") + rewardtext

func questcompleted1():
	Manager.p1cogs += 1
	Manager.p1deaths = 0
	Manager.p2deaths = 0
	if Manager.questreward == 1:
		Manager.p1gold += Manager.questrewardamount
	elif Manager.questreward == 2:
		Manager.p1HP += Manager.questrewardamount
	elif Manager.questreward == 3:
		Manager.spawn("res://Entities/Robot.tscn",Vector2(152*Manager.gamescale,318*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Robot.tscn",Vector2(152*Manager.gamescale,338*Manager.gamescale),0,1)
	elif Manager.questreward == 4:
		Manager.spawn("res://Entities/Sniper.tscn",Vector2(152*Manager.gamescale,178*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Sniper.tscn",Vector2(152*Manager.gamescale,478*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Sniper.tscn",Vector2(152*Manager.gamescale,328*Manager.gamescale),0,1)
	elif Manager.questreward == 5:
		Manager.spawn("res://Entities/Hunter.tscn",Vector2(160*Manager.gamescale,308*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Hunter.tscn",Vector2(160*Manager.gamescale,348*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Millionaire.tscn",Vector2(152*Manager.gamescale,328*Manager.gamescale),0,1)
	elif Manager.questreward == 6:
		Manager.spawn("res://Quests/Bank.tscn",Vector2(152*Manager.gamescale,328*Manager.gamescale),0,1)
	elif Manager.questreward == 7:
		Manager.spawn("res://Entities/Turtle.tscn",Vector2(152*Manager.gamescale,328*Manager.gamescale),0,1)
	elif Manager.questreward == 8:
		Manager.spawn("res://Entities/Turretplacer.tscn",Vector2(152*Manager.gamescale,328*Manager.gamescale),0,1)
	elif Manager.questreward == 9:
		Manager.spawn("res://Entities/Tank.tscn",Vector2(152*Manager.gamescale,328*Manager.gamescale),0,1)
	elif Manager.questreward == 10:
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(152*Manager.gamescale,318*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(152*Manager.gamescale,338*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(152*Manager.gamescale,298*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(152*Manager.gamescale,358*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(152*Manager.gamescale,278*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(152*Manager.gamescale,378*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(152*Manager.gamescale,258*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(152*Manager.gamescale,398*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(152*Manager.gamescale,238*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(152*Manager.gamescale,418*Manager.gamescale),0,1)
	elif Manager.questreward == 11:
		Manager.spawn("res://Entities/Demon.tscn",Vector2(152*Manager.gamescale,328*Manager.gamescale),0,1)
	elif Manager.questreward == 12:
		Manager.spawn("res://Entities/Icemage.tscn",Vector2(152*Manager.gamescale,328*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Icemage.tscn",Vector2(152*Manager.gamescale,358*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Icemage.tscn",Vector2(152*Manager.gamescale,298*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Icemage.tscn",Vector2(152*Manager.gamescale,388*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Icemage.tscn",Vector2(152*Manager.gamescale,268*Manager.gamescale),0,1)
	elif Manager.questreward == 13:
		Manager.spawn("res://Entities/Speardude.tscn",Vector2(160*Manager.gamescale,308*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Speardude.tscn",Vector2(160*Manager.gamescale,348*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Controller.tscn",Vector2(152*Manager.gamescale,328*Manager.gamescale),0,1)
	elif Manager.questreward == 14:
		Manager.spawn("res://Entities/Skeleton.tscn",Vector2(160*Manager.gamescale,308*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Skeleton.tscn",Vector2(160*Manager.gamescale,348*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Zombie.tscn",Vector2(152*Manager.gamescale,328*Manager.gamescale),0,1)
	elif Manager.questreward == 15:
		Manager.spawn("res://Entities/Healer.tscn",Vector2(152*Manager.gamescale,308*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Healer.tscn",Vector2(152*Manager.gamescale,348*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Claymonster.tscn",Vector2(160*Manager.gamescale,328*Manager.gamescale),0,1)
	elif Manager.questreward == 16:
		Manager.spawn("res://Entities/Chargeballshooter.tscn",Vector2(152*Manager.gamescale,208*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Chargeballshooter.tscn",Vector2(152*Manager.gamescale,448*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Shieldorb.tscn",Vector2(160*Manager.gamescale,208*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Shieldorb.tscn",Vector2(160*Manager.gamescale,448*Manager.gamescale),0,1)
	elif Manager.questreward == 17:
		Manager.spawn("res://Entities/Jedi.tscn",Vector2(152*Manager.gamescale,328*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Jedi.tscn",Vector2(152*Manager.gamescale,358*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Jedi.tscn",Vector2(152*Manager.gamescale,298*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Jedi.tscn",Vector2(152*Manager.gamescale,388*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Jedi.tscn",Vector2(152*Manager.gamescale,268*Manager.gamescale),0,1)
	elif Manager.questreward == 18:
		Manager.spawn("res://Entities/Vampire.tscn",Vector2(160*Manager.gamescale,308*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Vampire.tscn",Vector2(160*Manager.gamescale,348*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Spider.tscn",Vector2(152*Manager.gamescale,328*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Spider.tscn",Vector2(152*Manager.gamescale,358*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Spider.tscn",Vector2(152*Manager.gamescale,298*Manager.gamescale),0,1)
	elif Manager.questreward == 19:
		Manager.spawn("res://Entities/Mole.tscn",Vector2(152*Manager.gamescale,328*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Mole.tscn",Vector2(152*Manager.gamescale,358*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Mole.tscn",Vector2(152*Manager.gamescale,298*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Mole.tscn",Vector2(152*Manager.gamescale,388*Manager.gamescale),0,1)
		Manager.spawn("res://Entities/Mole.tscn",Vector2(152*Manager.gamescale,268*Manager.gamescale),0,1)
	elif Manager.questreward == 20:
		Manager.spawn("res://Entities/Bossmech.tscn",Vector2(152*Manager.gamescale,328*Manager.gamescale),0,1)
	for child in get_children():
		if child is Node2D:
			child.queue_free()
	Manager.questreward = 0
	Manager.questtask = 0
	Manager.questrewardamount = 0
	Manager.p1deaths = 0
	Manager.p2deaths = 0
	get_parent().get_node("Questspawn").start(randi_range(50,70))
	$AnimationPlayer.play("Complete")
	modulate = Color(1,0,0)
	Manager.add_sound(load("res://Sounds/Important/mission-failed-well-get-em-next-time_n5JntMK.mp3"), tree_exited, 4)

func questcompleted2():
	Manager.p2cogs += 1
	Manager.p1deaths = 0
	Manager.p2deaths = 0
	if Manager.questreward == 1:
		Manager.p2gold += Manager.questrewardamount
	elif Manager.questreward == 2:
		Manager.p2HP += Manager.questrewardamount
	elif Manager.questreward == 3:
		Manager.spawn("res://Entities/Robot.tscn",Vector2(988*Manager.gamescale,318*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Robot.tscn",Vector2(988*Manager.gamescale,338*Manager.gamescale),0,2)
	elif Manager.questreward == 4:
		Manager.spawn("res://Entities/Sniper.tscn",Vector2(988*Manager.gamescale,178*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Sniper.tscn",Vector2(988*Manager.gamescale,478*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Sniper.tscn",Vector2(988*Manager.gamescale,328*Manager.gamescale),0,2)
	elif Manager.questreward == 5:
		Manager.spawn("res://Entities/Hunter.tscn",Vector2(980*Manager.gamescale,308*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Hunter.tscn",Vector2(980*Manager.gamescale,348*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Millionaire.tscn",Vector2(988*Manager.gamescale,328*Manager.gamescale),0,2)
	elif Manager.questreward == 6:
		Manager.spawn("res://Quests/Bank.tscn",Vector2(988*Manager.gamescale,328*Manager.gamescale),0,2)
	elif Manager.questreward == 7:
		Manager.spawn("res://Entities/Turtle.tscn",Vector2(988*Manager.gamescale,328*Manager.gamescale),0,2)
	elif Manager.questreward == 8:
		Manager.spawn("res://Entities/Turretplacer.tscn",Vector2(988*Manager.gamescale,328*Manager.gamescale),0,2)
	elif Manager.questreward == 9:
		Manager.spawn("res://Entities/Tank.tscn",Vector2(988*Manager.gamescale,328*Manager.gamescale),0,2)
	elif Manager.questreward == 10:
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(988*Manager.gamescale,318*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(988*Manager.gamescale,338*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(988*Manager.gamescale,298*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(988*Manager.gamescale,358*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(988*Manager.gamescale,278*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(988*Manager.gamescale,378*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(988*Manager.gamescale,258*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(988*Manager.gamescale,398*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(988*Manager.gamescale,238*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Sprinter.tscn",Vector2(988*Manager.gamescale,418*Manager.gamescale),0,2)
	elif Manager.questreward == 11:
		Manager.spawn("res://Entities/Demon.tscn",Vector2(988*Manager.gamescale,328*Manager.gamescale),0,2)
	elif Manager.questreward == 12:
		Manager.spawn("res://Entities/Icemage.tscn",Vector2(988*Manager.gamescale,328*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Icemage.tscn",Vector2(988*Manager.gamescale,358*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Icemage.tscn",Vector2(988*Manager.gamescale,298*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Icemage.tscn",Vector2(988*Manager.gamescale,388*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Icemage.tscn",Vector2(988*Manager.gamescale,268*Manager.gamescale),0,2)
	elif Manager.questreward == 13:
		Manager.spawn("res://Entities/Speardude.tscn",Vector2(980*Manager.gamescale,308*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Speardude.tscn",Vector2(980*Manager.gamescale,348*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Controller.tscn",Vector2(988*Manager.gamescale,328*Manager.gamescale),0,2)
	elif Manager.questreward == 14:
		Manager.spawn("res://Entities/Skeleton.tscn",Vector2(980*Manager.gamescale,308*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Skeleton.tscn",Vector2(980*Manager.gamescale,348*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Zombie.tscn",Vector2(988*Manager.gamescale,328*Manager.gamescale),0,2)
	elif Manager.questreward == 15:
		Manager.spawn("res://Entities/Healer.tscn",Vector2(988*Manager.gamescale,308*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Healer.tscn",Vector2(988*Manager.gamescale,348*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Claymonster.tscn",Vector2(980*Manager.gamescale,328*Manager.gamescale),0,2)
	elif Manager.questreward == 16:
		Manager.spawn("res://Entities/Chargeballshooter.tscn",Vector2(988*Manager.gamescale,208*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Chargeballshooter.tscn",Vector2(988*Manager.gamescale,448*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Shieldorb.tscn",Vector2(980*Manager.gamescale,208*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Shieldorb.tscn",Vector2(980*Manager.gamescale,448*Manager.gamescale),0,2)
	elif Manager.questreward == 17:
		Manager.spawn("res://Entities/Jedi.tscn",Vector2(988*Manager.gamescale,328*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Jedi.tscn",Vector2(988*Manager.gamescale,358*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Jedi.tscn",Vector2(988*Manager.gamescale,298*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Jedi.tscn",Vector2(988*Manager.gamescale,388*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Jedi.tscn",Vector2(988*Manager.gamescale,268*Manager.gamescale),0,2)
	elif Manager.questreward == 18:
		Manager.spawn("res://Entities/Vampire.tscn",Vector2(980*Manager.gamescale,308*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Vampire.tscn",Vector2(980*Manager.gamescale,348*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Spider.tscn",Vector2(988*Manager.gamescale,328*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Spider.tscn",Vector2(988*Manager.gamescale,358*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Spider.tscn",Vector2(988*Manager.gamescale,298*Manager.gamescale),0,2)
	elif Manager.questreward == 19:
		Manager.spawn("res://Entities/Mole.tscn",Vector2(988*Manager.gamescale,328*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Mole.tscn",Vector2(988*Manager.gamescale,358*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Mole.tscn",Vector2(988*Manager.gamescale,298*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Mole.tscn",Vector2(988*Manager.gamescale,388*Manager.gamescale),0,2)
		Manager.spawn("res://Entities/Mole.tscn",Vector2(988*Manager.gamescale,268*Manager.gamescale),0,2)
	elif Manager.questreward == 20:
		Manager.spawn("res://Entities/Bossmech.tscn",Vector2(988,328),0,2)
	for child in get_children():
		if child is Node2D:
			child.queue_free()
	Manager.questreward = 0
	Manager.questtask = 0
	Manager.questrewardamount = 0
	Manager.p1deaths = 0
	Manager.p2deaths = 0
	get_parent().get_node("Questspawn").start(randi_range(40,100))
	$AnimationPlayer.play("Complete")
	Manager.add_sound(load("res://Sounds/Important/mission-failed-well-get-em-next-time_n5JntMK.mp3"), tree_exited, 4)
	modulate = Color(0,0,1)


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	await get_tree().create_timer(3).timeout
	queue_free()
