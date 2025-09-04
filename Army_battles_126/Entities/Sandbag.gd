extends CharacterBody2D

@export var player = 1
var sees = false
var speed = 0
var slow = 1.08
var distance
var sight = 0
var attackrange = INF
var HP = 10
var maxHP = 10
var scenepath = "res://Entities/Sandbag.tscn"
var firer = false # should decay or not
func _ready():
	if player == 1:
		modulate = Color(1, 0.5, 0.5)
	else:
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
	velocity /= slow
	if $Startmoving.time_left == 0:
		move_and_slide()

func die():
	if is_in_group("Bomb") and not is_in_group("Cursed"):
		Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
	if is_in_group("Webbed"):
		var removeweb = true
		remove_from_group("Webbed")
	if is_in_group("Cursed"):
		remove_from_group("Cursed")
		$Cursed.queue_free()
		HP = maxHP
		if player == 1:
			player = 2
		else:
			player = 1
	else:
		queue_free()


func _on_decay_timeout() -> void:
	if firer == true:
		HP -= 1
		$Decay.start(0.6)
