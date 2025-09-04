extends CharacterBody2D
class_name Player

@export var player = 1
var freespot = TorusMesh
var speed = 300
@export var testing = false
var spawnselected = 1
var amountoftroops = 0
var troops := {
	1: {
		"sprite": "res://Sprites/Minion.png",
		"spawn": "res://Entities/Minion.tscn",
		"cost": 1
	},
	2: {
		"sprite": "res://Sprites/Mysteryegg.png",
		"spawn": "res://Entities/Mysteryegg.tscn",
		"cost": 2
	},
	3: {
		"sprite": "res://Sprites/Rugbyplayer.png",
		"spawn": "res://Entities/Rugbyplayer.tscn",
		"cost": 2
	},
	4: {
		"sprite": "res://Sprites/Sprinter.png",
		"spawn": "res://Entities/Sprinter.tscn",
		"cost": 2,
		"alias": "runner",
	},
	5: {
		"sprite": "res://Sprites/Shieldbarer.png",
		"spawn": "res://Entities/Shieldbarer.tscn",
		"cost": 2,
		"alias": "shield dude",
	},
	6: {
		"sprite": "res://Sprites/Icemage.png",
		"spawn": "res://Entities/Icemage.tscn",
		"cost": 2,
		"alias": "freezer mage",
	},
	7: {
		"sprite": "res://Sprites/Grappler.png",
		"spawn": "res://Entities/Grappler.tscn",
		"cost": 2,
	},
	8: {
		"sprite": "res://Sprites/Dasher.png",
		"spawn": "res://Entities/Dasher.tscn",
		"cost": 2
	},
	9: {
		"sprite": "res://Sprites/Spider.png",
		"spawn": "res://Entities/Spider.tscn",
		"cost": 2
	},
	10: {
		"sprite": "res://Sprites/Dangerousgift.png",
		"spawn": "res://Entities/Dangerousgift.tscn",
		"cost": 2
	},
	11: {
		"sprite": "res://Sprites/Mimic.png",
		"spawn": "res://Entities/Mimic.tscn",
		"cost": 2
	},
	12: {
		"sprite": "res://Sprites/Penguin.png",
		"spawn": "res://Entities/Penguin.tscn",
		"cost": 2
	},
	13: {
		"sprite": "res://Sprites/Guard.png",
		"spawn": "res://Entities/Guard.tscn",
		"cost": 3
	},
	14: {
		"sprite": "res://Sprites/Imposter.png",
		"spawn": "res://Entities/Imposter.tscn",
		"cost": 3,
		"alias": "augy big eyes",
	},
	15: {
		"sprite": "res://Sprites/Troopcarrage.png",
		"spawn": "res://Entities/Troopcarrage.tscn",
		"cost": 3,
		"alias": "shield",
	},
	16: {
		"sprite": "res://Sprites/Cheerleader.png",
		"spawn": "res://Entities/Cheerleader.tscn",
		"cost": 3
	},
	17: {
		"sprite": "res://Sprites/Sandbagfighter.png",
		"spawn": "res://Entities/Sandbagfighter.tscn",
		"cost": 3,
		"alias": "stone rock stein",
	},
	18: {
		"sprite": "res://Sprites/Mindstunner.png",
		"spawn": "res://Entities/Mindstunner.tscn",
		"cost": 3,
		"alias": "mind summoner",
	},
	19: {
		"sprite": "res://Sprites/Healer.png",
		"spawn": "res://Entities/Healer.tscn",
		"cost": 3,
		"alias": "medic",
	},
	20: {
		"sprite": "res://Sprites/Archer.png",
		"spawn": "res://Entities/Archer.tscn",
		"cost": 3,
		"alias": "bow",
	},
	21: {
		"sprite": "res://Sprites/Shieldorb.png",
		"spawn": "res://Entities/Shieldorb.tscn",
		"cost": 3
	},
	22: {
		"sprite": "res://Sprites/Moledown.png",
		"spawn": "res://Entities/Mole.tscn",
		"cost": 3
	},
	23: {
		"sprite": "res://Sprites/Alien.png",
		"spawn": "res://Entities/Alien.tscn",
		"cost": 3
	},
	24: {
		"sprite": "res://Sprites/Jedi.png",
		"spawn": "res://Entities/Jedi.tscn",
		"cost": 3,
		"alias": "padawan",
	},
	25: {
		"sprite": "res://Sprites/Chargeballshooter.png",
		"spawn": "res://Entities/Chargeballshooter.tscn",
		"cost": 3,
		"alias": "chain",
	},
	26: {
		"sprite": "res://Sprites/Startrapper.png",
		"spawn": "res://Entities/Startrapper.tscn",
		"cost": 3,
		"alias": "all star",
	},
	27: {
		"sprite": "res://Sprites/Unicornwithhorn.png",
		"spawn": "res://Entities/Unicorn.tscn",
		"cost": 3
	},
	28: {
		"sprite": "res://Sprites/Cupid.png",
		"spawn": "res://Entities/Cupid.tscn",
		"cost": 3
	},
	29: {
		"sprite": "res://Sprites/Swordspinner.png",
		"spawn": "res://Entities/Swordspinner.tscn",
		"cost": 3
	},
	30: {
		"sprite": "res://Sprites/Lightningsamurai.png",
		"spawn": "res://Entities/Lightningsamurai.tscn",
		"cost": 4,
	},
	31: {
		"sprite": "res://Sprites/Beatboxer.png",
		"spawn": "res://Entities/Beatboxer.tscn",
		"cost": 4
	},
	32: {
		"sprite": "res://Sprites/Frostmage.png",
		"spawn": "res://Entities/Frostmage.tscn",
		"cost": 4,
		"alias": "mage",
	},
	33: {
		"sprite": "res://Sprites/Speardude.png",
		"spawn": "res://Entities/Speardude.tscn",
		"cost": 4
	},
	34: {
		"sprite": "res://Sprites/Millionaire.png",
		"spawn": "res://Entities/Millionaire.tscn",
		"cost": 4,
		"alias": "coin cannon",
	},
	35: {
		"sprite": "res://Sprites/Demonsummoner.png",
		"spawn": "res://Entities/Demonsummoner.tscn",
		"cost": 4,
		"alias": "cultist",
	},
	36: {
		"sprite": "res://Sprites/Troopeater.png",
		"spawn": "res://Entities/Troopeater.tscn",
		"cost": 4,
		"alias": "gobbler",
	},
	37: {
		"sprite": "res://Sprites/Vampire.png",
		"spawn": "res://Entities/Vampire.tscn",
		"cost": 4
	},
	38: {
		"sprite": "res://Sprites/Lightningcaller.png",
		"spawn": "res://Entities/Lightningcaller.tscn",
		"cost": 4,
		"alias": "mage",
	},
	39: {
		"sprite": "res://Sprites/Chainballshooter.png",
		"spawn": "res://Entities/Chainballshooter.tscn",
		"cost": 4,
		"alias": "combo shot",
	},
	40: {
		"sprite": "res://Sprites/Medusa.png",
		"spawn": "res://Entities/Medusa.tscn",
		"cost": 4,
		"alias": "stone",
	},
	41: {
		"sprite": "res://Sprites/Armyant.png",
		"spawn": "res://Entities/Armyant.tscn",
		"cost": 4,
		"alias": "we are number one",
	},
	42: {
		"sprite": "res://Sprites/Stalker.png",
		"spawn": "res://Entities/Stalker.tscn",
		"cost": 4,
		"alias": "ninja invisible shuriken",
	},
	43: {
		"sprite": "res://Sprites/Controller.png",
		"spawn": "res://Entities/Controller.tscn",
		"cost": 4,
		"alias": "sus converter",
	},
	44: {
		"sprite": "res://Sprites/Watermage.png",
		"spawn": "res://Entities/Watermage.tscn",
		"cost": 4,
		"alias": "mage",
	},
	45: {
		"sprite": "res://Sprites/Sniperdude.png",
		"spawn": "res://Entities/Sniper.tscn",
		"cost": 5
	},
	46: {
		"sprite": "res://Sprites/Regenspiker.png",
		"spawn": "res://Entities/Regenspiker.tscn",
		"cost": 5,
		"alias": "heal",
	},
	47: {
		"sprite": "res://Sprites/Mantaray.png",
		"spawn": "res://Entities/Mantaray.tscn",
		"cost": 5,
		"alias": "nerf nerve annoying goofy",
	},
	48: {
		"sprite": "res://Sprites/Bombplacer.png",
		"spawn": "res://Entities/Bombplacer.tscn",
		"cost": 5
	},
	49: {
		"sprite": "res://Sprites/Spiritsummoner.png",
		"spawn": "res://Entities/Spiritsummoner.tscn",
		"cost": 5
	},
	50: {
		"sprite": "res://Sprites/Turretplacer.png",
		"spawn": "res://Entities/Turretplacer.tscn",
		"cost": 5
	},
	51: {
		"sprite": "res://Sprites/Skeleton.png",
		"spawn": "res://Entities/Skeleton.tscn",
		"cost": 5
	},
	52: {
		"sprite": "res://Sprites/Firemage.png",
		"spawn": "res://Entities/Firemage.tscn",
		"cost": 5,
		"alias": "mage",
	},
	53: {
		"sprite": "res://Sprites/Hunter.png",
		"spawn": "res://Entities/Hunter.tscn",
		"cost": 5,
		"alias": "money",
	},
	54: {
		"sprite": "res://Sprites/Zombie.png",
		"spawn": "res://Entities/Zombie.tscn",
		"cost": 5
	},
	55: {
		"sprite": "res://Sprites/Portal.png",
		"spawn": "res://Entities/Portal.tscn",
		"cost": 5,
		"alias": "teleporter",
	},
	56: {
		"sprite": "res://Sprites/Cloner.png",
		"spawn": "res://Entities/Cloner.tscn",
		"cost": 5
	},
	57: {
		"sprite": "res://Sprites/Anglerfish.png",
		"spawn": "res://Entities/Anglerfish.tscn",
		"cost": 5
	},
	58: {
		"sprite": "res://Sprites/Jellyfish.png",
		"spawn": "res://Entities/Jellyfish.tscn",
		"cost": 5
	},
	59: {
		"sprite": "res://Sprites/Plaguedoctor.png",
		"spawn": "res://Entities/Plaguedoctor.tscn",
		"cost": 5,
		"alias": "walter white",
	},
	60: {
		"sprite": "res://Sprites/Timetraveller.png",
		"spawn": "res://Entities/Timetraveller.tscn",
		"cost": 5,
		"alias": "warper",
	},
	61: {
		"sprite": "res://Sprites/Goldgenerator.png",
		"spawn": "res://Entities/Goldgenerator.tscn",
		"cost": 5,
		"alias": "bank money mule maker",
	},
	62: {
		"sprite": "res://Sprites/Ballista.png",
		"spawn": "res://Entities/Ballista.tscn",
		"cost": 5,
		"alias": "static stationary arrow shooter",
	},
	63: {
		"sprite": "res://Sprites/Diskthrower.png",
		"spawn": "res://Entities/Diskthrower.tscn",
		"cost": 5,
	},
	64: {
		"sprite": "res://Sprites/Cyclops.png",
		"spawn": "res://Entities/Cyclops.tscn",
		"cost": 5,
	},
	65: {
		"sprite": "res://Sprites/Stonemage.png",
		"spawn": "res://Entities/Stonemage.tscn",
		"cost": 6,
	},
	66: {
		"sprite": "res://Sprites/Bandit.png",
		"spawn": "res://Entities/Bandit.tscn",
		"cost": 6,
		"alias": "thief burgler",
	},
	67: {
		"sprite": "res://Sprites/Treemage.png",
		"spawn": "res://Entities/Treemage.tscn",
		"cost": 6,
		"alias": "mage",
	},
	68: {
		"sprite": "res://Sprites/Grimreaper.png",
		"spawn": "res://Entities/Grimreaper.tscn",
		"cost": 6
	},
	69: {
		"sprite": "res://Sprites/Rifledude.png",
		"spawn": "res://Entities/Rifledude.tscn",
		"cost": 6,
		"alias": "gun",
	},
	70: {
		"sprite": "res://Sprites/Teleporter.png",
		"spawn": "res://Entities/Teleporter.tscn",
		"cost": 6
	},
	71: {
		"sprite": "res://Sprites/Troyanpresent.png",
		"spawn": "res://Entities/Troyanpresent.tscn",
		"cost": 6,
		"alias": "elf spawner",
	},
	72: {
		"sprite": "res://Sprites/Siegecannon.png",
		"spawn": "res://Entities/Siegecannon.tscn",
		"cost": 6
	},
	73: {
		"sprite": "res://Sprites/100punch.png",
		"spawn": "res://Entities/100punch.tscn",
		"cost": 6,
		"alias": "1 punch",
	},
	74: {
		"sprite": "res://Sprites/Typecounter.png",
		"spawn": "res://Entities/Typecounter.tscn",
		"cost": 6
	},
	75: {
		"sprite": "res://Sprites/Clockworkmachine.png",
		"spawn": "res://Entities/Clockworkmachine.tscn",
		"cost": 6,
		"alias": "cannon",
	},
	76: {
		"sprite": "res://Sprites/Bulletprooflion.png",
		"spawn": "res://Entities/Bulletprooflion.tscn",
		"cost": 6,
	},
	77: {
		"sprite": "res://Sprites/Ghostmedium.png",
		"spawn": "res://Entities/Ghostmedium.tscn",
		"cost": 7,
		"alias": "spirit spawner",
	},
	78: {
		"sprite": "res://Sprites/Sandevistanuser.png",
		"spawn": "res://Entities/Sandevistanuser.tscn",
		"cost": 7,
		"alias": "time slower",
	},
	79: {
		"sprite": "res://Sprites/Claymonster.png",
		"spawn": "res://Entities/Claymonster.tscn",
		"cost": 7
	},
	80: {
		"sprite": "res://Sprites/Cannondudelauncher.png",
		"spawn": "res://Entities/Cannondudelauncher.tscn",
		"cost": 7,
		"alias": "shoot",
	},
	81: {
		"sprite": "res://Sprites/Diceroller.png",
		"spawn": "res://Entities/Diceroller.tscn",
		"cost": 8
	},
	82: {
		"sprite": "res://Sprites/Slotmachineicon.png",
		"spawn": "res://Entities/Slotmachine.tscn",
		"cost": 8
	},
	83: {
		"sprite": "res://Sprites/Robot.png",
		"spawn": "res://Entities/Robot.tscn",
		"cost": 8
	},
	84: {
		"sprite": "res://Sprites/Resurectingzombie.png",
		"spawn": "res://Entities/Resurectingzombie.tscn",
		"cost": 8
	},
	85: {
		"sprite": "res://Sprites/Dragon.png",
		"spawn": "res://Entities/Dragon.tscn",
		"cost": 9
	},
	86: {
		"sprite": "res://Sprites/Berserker.png",
		"spawn": "res://Entities/Berserker.tscn",
		"cost": 9
	},
	87: {
		"sprite": "res://Sprites/Puppeteer.png",
		"spawn": "res://Entities/Puppeteer.tscn",
		"cost": 10
	},
	88: {
		"sprite": "res://Sprites/Tank.png",
		"spawn": "res://Entities/Tank.tscn",
		"cost": 10
	},
	89: {
		"sprite": "res://Sprites/Wallpower.png",
		"spawn": "res://Entities/Wallpower.tscn",
		"cost": 10,
		"alias": "lawn mower",
	},
	90: {
		"sprite": "res://Sprites/Discoball.png",
		"spawn": "res://Entities/Discoball.tscn",
		"cost": 11
	},
	91: {
		"sprite": "res://Sprites/Turtle.png",
		"spawn": "res://Entities/Turtle.tscn",
		"cost": 12
	},
	92: {
		"sprite": "res://Sprites/Meteorgolem.png",
		"spawn": "res://Entities/Meteorgolem.tscn",
		"cost": 12
	},
	93: {
		"sprite": "res://Sprites/Coinscraper.png",
		"spawn": "res://Entities/Coinscraper.tscn",
		"cost": 12
	},
	94: {
		"sprite": "res://Sprites/Mechamaru.png",
		"spawn": "res://Entities/Mechamaru.tscn",
		"cost": 13,
		"alias": "pigeon viola anime",
	},
	95: {
		"sprite": "res://Sprites/Armoredtitan.png",
		"spawn": "res://Entities/Armoredtitan.tscn",
		"cost": 14,
		"alias": "boom bomb bomba bombaclat dash",
	},
	96: {
		"sprite": "res://Sprites/Car.png",
		"spawn": "res://Entities/Car.tscn",
		"cost": 16,
		"alias": "pirate ship transport",
	},
	97: {
		"sprite": "res://Sprites/Batterymachine.png",
		"spawn": "res://Entities/Batterymachine.tscn",
		"cost": 16,
	},
	98: {
		"sprite": "res://Sprites/Evolutioner1.png",
		"spawn": "res://Entities/Evolutioner.tscn",
		"cost": 20,
		"alias": "20 euro unit zwanzig scam",
	},
	99: {
		"sprite": "res://Sprites/Bossmech.png",
		"spawn": "res://Entities/Bossmech.tscn",
		"cost": 44,
		"alias": "boss destroya",
	},
	100: {
		"sprite": "res://Sprites/Questionmark.png",
		"spawn": "res://Entities/Demon.tscn",
		"cost": 1000,
		"random": true,
		"alias": "random unit",
	}
}
var siege := {
	1: {
		"sprite": "res://Sprites/Cannon.png",
		"spawn": "res://Siegequipment/Cannon.tscn",
		"cost": 4
	},
	2: {
		"sprite": "res://Sprites/Powerupbox.png",
		"spawn": "res://Siegequipment/Blockade.tscn",
		"cost": 1
	},
	3: {
		"sprite": "res://Sprites/Armoredbank.png",
		"spawn": "res://Siegequipment/Armoredbank.tscn",
		"cost": 6
	},
	4: {
		"sprite": "res://Sprites/Battleram.png",
		"spawn": "res://Entities/Battleram.tscn",
		"cost": 4
	},
	5: {
		"sprite": "res://Sprites/Airstrike.png",
		"spawn": "res://Siegequipment/Airstrike.tscn",
		"cost": 7
	},
	6: {
		"sprite": "res://Sprites/Rugbybarrack.png",
		"spawn": "res://Siegequipment/Rugbybarrack.tscn",
		"cost": 5
	},
	7: {
		"sprite": "res://Sprites/Obelisk.png",
		"spawn": "res://Siegequipment/Obelisk.tscn",
		"cost": 5
	},
	8: {
		"sprite": "res://Sprites/Patrolturtle.png",
		"spawn": "res://Entities/Patrolturtle.tscn",
		"cost": 7
	},
	9: {
		"sprite": "res://Sprites/Deathstar.png",
		"spawn": "res://Siegequipment/Deathstar.tscn",
		"cost": 6
	}
}
#janky and bad solution random team:
var slot1
var slot2
var slot3
var slot4
var slot5 = 0
var amountofslots = 5 # for troops
#from now on for siegeequipment
var siege1
var siege2
var siege3
var amountofsiege

var siegeselected = 1
var troopactive = true #if true, player is in troopplacing interface
var withsieges = true

func _ready():
	#var totalcost = 0
	#for i in troops.size():
		#totalcost += troops[i+1]["cost"]
	#print(totalcost)
	$Randomunitmarker.global_rotation_degrees = 0
	if not withsieges:
		$Cogs.hide()
	amountoftroops = troops.size()
	amountofsiege = siege.size()
	if testing == true:
		Manager.p1gold = 10000
		Manager.p2gold = 10000
		Manager.p1HP = 100000
		Manager.p2HP = 100000
		Manager.p1cogs = 10000
		Manager.p2cogs = 10000
	randomteam()
	spawnselected = slot1
	siegeselected = siege1
	randomunitnew()
	if player == 1:
		$Sprite2D.modulate = Color(1,0.5,0.5,0.7)
		$Sprite2D.rotation_degrees = 0
	if player == 2:
		$Sprite2D.rotation_degrees = 180
		$Sprite2D.modulate = Color(0.5,0.5,1,0.7)

func _physics_process(delta):
	botcontrols()
	movement()
	spawncontrols()
	if troopactive == true:
		$Goldneeded.text = str(troops[spawnselected]["cost"])
	else:
		$Goldneeded.text = str(siege[siegeselected]["cost"])
	if player == 1:
		if Manager.p1gold <= 0:
			$Gold.text = "0"
		else:
			$Gold.text = str(Manager.p1gold)
		$HP.text = str(Manager.p1HP)
		$Cogs.text = str(Manager.p1cogs)
	else:
		if Manager.p2gold <= 0:
			$Gold.text = "0"
		else:
			$Gold.text = str(Manager.p2gold)
		$HP.text = str(Manager.p2HP)
		$Cogs.text = str(Manager.p2cogs)
	if troopactive == true:
		$Sprite2D.texture = load(troops[spawnselected]["sprite"])
	else:
		$Sprite2D.texture = load(siege[siegeselected]["sprite"])
	if spawnselected == 2 and player == 2:
		$Sprite2D.global_rotation_degrees = 0
	elif player == 2:
		$Sprite2D.global_rotation_degrees = 180

func movement():
	if player == 1:
		velocity = Vector2(0,0)
		if Input.is_action_pressed("A"):
			velocity.x = -speed
		if Input.is_action_pressed("D"):
			velocity.x = speed
		if Input.is_action_pressed("W"):
			velocity.y = -speed
		if Input.is_action_pressed("S"):
			velocity.y = speed
		move_and_slide()
	if player == 2:
		velocity = Vector2(0,0)
		if Input.is_action_pressed("left"):
			velocity.x = -speed
		if Input.is_action_pressed("right"):
			velocity.x = speed
		if Input.is_action_pressed("up"):
			velocity.y = -speed
		if Input.is_action_pressed("down"):
			velocity.y = speed
		move_and_slide()

func spawncontrols():
	if troopactive == false:
		freespot = true
		for body in $Area2D.get_overlapping_bodies():
			if body.is_in_group("Fortress"):
				freespot = false
	if player == 1:
		if Input.is_action_just_pressed("switchmodep1") and withsieges:
			if troopactive == true:
				troopactive = false
			else:
				troopactive = true
		if Input.is_action_just_pressed("1"):
			left()
		if Input.is_action_just_pressed("3"):
			right()
		if troopactive == true:
			if spawnselected == amountoftroops:
				randomunitcode()
			elif Input.is_action_pressed("2") and $Spawnwait.time_left == 0 and Manager.p1gold >= troops[spawnselected]["cost"]:
				Manager.p1gold -= troops[spawnselected]["cost"]
				$Spawnwait.start()
				Manager.spawn(troops[spawnselected]["spawn"], global_position, global_rotation_degrees, player, get_parent())
		elif freespot:
			if Input.is_action_pressed("2") and $Spawnwait.time_left == 0 and Manager.p1cogs >= siege[siegeselected]["cost"]:
				Manager.p1cogs -= siege[siegeselected]["cost"]
				$Spawnwait.start()
				Manager.spawn(siege[siegeselected]["spawn"], global_position, global_rotation_degrees, player, get_parent())
	if player == 2:
		if Input.is_action_just_pressed("switchmodep2") and withsieges:
			if troopactive == true:
				troopactive = false
			else:
				troopactive = true
		if Input.is_action_just_pressed("I"):
			left()
		if Input.is_action_just_pressed("P"):
			right()
		if troopactive == true:
			if spawnselected == amountoftroops:
				randomunitcode()
			elif Input.is_action_pressed("O") and $Spawnwait.time_left == 0 and Manager.p2gold >= troops[spawnselected]["cost"]:
				Manager.p2gold -= troops[spawnselected]["cost"]
				$Spawnwait.start()
				Manager.spawn(troops[spawnselected]["spawn"], global_position, global_rotation_degrees, player, get_parent())
		elif freespot:
			if Input.is_action_pressed("O") and $Spawnwait.time_left == 0 and Manager.p2cogs >= siege[siegeselected]["cost"]:
				Manager.p2cogs -= siege[siegeselected]["cost"]
				$Spawnwait.start()
				Manager.spawn(siege[siegeselected]["spawn"], global_position, global_rotation_degrees, player, get_parent())

	if player == 1:
		if Input.is_action_just_pressed("p1card") and get_parent().p1card != 0:
			Manager.spawn(get_parent().cards[get_parent().p1card]["scene"], get_parent().get_node("P1card").global_position, global_rotation_degrees, player, get_parent())
			get_parent().p1card = 0
	if player == 2:
		if Input.is_action_just_pressed("p2card") and get_parent().p2card != 0:
			Manager.spawn(get_parent().cards[get_parent().p2card]["scene"], get_parent().get_node("P2card").global_position, global_rotation_degrees, player, get_parent())
			get_parent().p2card = 0
	if spawnselected == amountoftroops:
		$Randomunitmarker.visible = true
	else:
		$Randomunitmarker.visible = false

func randomteam():
	randomize()
	
	var temp: Array = troops.values()
	var chosen := []
	
	for i in 5:
		var pick: Dictionary = temp.pick_random()
		chosen.append(pick)
		temp.erase(pick)
	
	for i in len(chosen):
		set("slot%s" % str(i + 1), troops.find_key(chosen[i]))
		#
	
	#slot1 = randi_range(1,amountoftroops)
	#slot2 = randi_range(1,amountoftroops)
	#slot3 = randi_range(1,amountoftroops)
	#slot4 = randi_range(1,amountoftroops)
	#if amountofslots == 5:
		#slot5 = randi_range(1,amountofsiege)
	#opt2()
	#opt3()
	#opt4()
	#if amountofslots == 5:
		#opt5()
	siege1 = randi_range(1,amountofsiege)
	siege2 = randi_range(1,amountofsiege)
	siege3 = randi_range(1,amountofsiege)
	siegeopt2()
	siegeopt3()
func opt2():
	if slot2 == slot1:
		slot2 = randi_range(1,amountoftroops)
		opt2()
func opt3():
	if slot3 == slot1 or slot3 == slot2:
		slot3 = randi_range(1,amountoftroops)
		opt3()
func opt4():
	if slot4 == slot1 or slot4 == slot2 or slot4 == slot3:
		slot4 = randi_range(1,amountoftroops)
		opt4()
func opt5():
	if slot5 == slot1 or slot5 == slot2 or slot5 == slot3 or slot5 == slot4:
		slot5 = randi_range(1,amountoftroops)
		opt5()

func siegeopt2():
	if siege2 == siege1:
		siege2 = randi_range(1,amountofsiege)
		siegeopt2()
func siegeopt3():
	if siege3 == siege1 or siege3 == siege2:
		siege3 = randi_range(1,amountofsiege)
		siegeopt3()
func left():
	if troopactive == true:
		spawnselected -= 1
		if spawnselected < 1:
			spawnselected = amountoftroops
		if testing == false:
			if spawnselected == slot1 or spawnselected == slot2 or spawnselected == slot3 or spawnselected == slot4 or spawnselected == slot5:
				pass
			else:
				left()
	else:
		siegeselected -= 1
		if siegeselected < 1:
			siegeselected = amountofsiege
		if testing == false:
			if siegeselected == siege1 or siegeselected == siege2 or siegeselected == siege3:
				pass
			else:
				left()

func right():
	if troopactive == true:
		spawnselected += 1
		if spawnselected > amountoftroops:
			spawnselected = 1
		if testing == false:
			if spawnselected == slot1 or spawnselected == slot2 or spawnselected == slot3 or spawnselected == slot4 or spawnselected == slot5:
				pass
			else:
				right()
	else:
		siegeselected += 1
		if siegeselected > amountofsiege:
			siegeselected = 1
		if testing == false:
			if siegeselected == siege1 or siegeselected == siege2 or siegeselected == siege3:
				pass
			else:
				right()

func get_combo_array() -> Array:
	var s1: String = troops[slot1]["spawn"]
	s1 = s1.replace("res://Entities/", "")
	
	if troops[slot1].has("random"):
		s1 = "RandomUnit.tscn"
	
	var s2: String = troops[slot2]["spawn"]
	s2 = s2.replace("res://Entities/", "")
	
	if troops[slot2].has("random"):
		s2 = "RandomUnit.tscn"
	
	var s3: String = troops[slot3]["spawn"]
	s3 = s3.replace("res://Entities/", "")
	
	if troops[slot3].has("random"):
		s3 = "RandomUnit.tscn"
	
	var s4: String = troops[slot4]["spawn"]
	s4 = s4.replace("res://Entities/", "")
	
	if troops[slot4].has("random"):
		s4 = "RandomUnit.tscn"
	
	var s5: String = troops[slot5]["spawn"]
	s5 = s5.replace("res://Entities/", "")
	
	if troops[slot5].has("random"):
		s5 = "RandomUnit.tscn"
	
	return [s1, s2, s3, s4, s5]

func randomunitcode():
	if Input.is_action_pressed("2") and $Spawnwait.time_left == 0 and Manager.p1gold >= troops[spawnselected]["cost"] and player == 1:
		Manager.p1gold -= troops[spawnselected]["cost"]
		$Spawnwait.start()
		Manager.spawn(troops[spawnselected]["spawn"], global_position, global_rotation_degrees, player, get_parent())
		randomunitnew()
	if Input.is_action_pressed("O") and $Spawnwait.time_left == 0 and Manager.p2gold >= troops[spawnselected]["cost"] and player == 2:
		Manager.p2gold -= troops[spawnselected]["cost"]
		$Spawnwait.start()
		Manager.spawn(troops[spawnselected]["spawn"], global_position, global_rotation_degrees, player, get_parent())
		randomunitnew()

func randomunitnew():
	var copiedunit = 0
	while copiedunit == 0 or copiedunit == slot1 or copiedunit == slot2 or copiedunit == slot3 or copiedunit == slot4 or copiedunit == slot5:
		copiedunit = randi_range(1,amountoftroops)
	troops[amountoftroops]["cost"] = troops[copiedunit]["cost"]
	troops[amountoftroops]["sprite"] = troops[copiedunit]["sprite"]
	troops[amountoftroops]["spawn"] = troops[copiedunit]["spawn"]

func botcontrols():
	pass
