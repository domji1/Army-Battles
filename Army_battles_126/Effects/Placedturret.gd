extends Node2D

@export var player = 1
var sees = false
var distance = INF
var attackrange = 150

func _ready():
	$Attack.start(0.1)
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)

func _physics_process(delta):
	player = get_parent().player
	if player == 1:
		global_rotation_degrees = 0
		modulate = Color(1, 0.5, 0.5)
	else:
		global_rotation_degrees = 180
		modulate = Color(0.5, 0.5, 1)
	if self.get_parent().visible == true:
		attack()

func attack():
	var distance = 100000
	var sees = false
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player") and body != self.get_parent():
			if body.player != player:
				sees = true
				if global_position.distance_to(body.global_position) < attackrange:
					look_at(body.global_position)
					if $Attack.time_left == 0:
						$Attack.start(2)
						Manager.spawn("res://Projectiles/Turretshot.tscn", $Marker2D.global_position, global_rotation_degrees, player)
