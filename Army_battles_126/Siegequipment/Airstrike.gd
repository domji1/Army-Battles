extends StaticBody2D

var HP = 3
var maxHP = 3
@export var player = 1
var velocity = Vector2(0,0)
var isshield
var distance
var attackrange = 300

func _ready() -> void:
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	else:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)

func _physics_process(delta: float) -> void:
	if HP <= 0 and HP != -100:
		if is_in_group("Bomb"):
			Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
		queue_free()
	attack()

func attack():
	distance = 100000
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				if global_position.distance_to(body.global_position) < attackrange:
					if $Attack.time_left == 0:
						$Attack.start(19)
						Manager.spawn("res://Projectiles/Meteorite.tscn",body.global_position,rotation_degrees,player)

func delete():
	pass
