extends StaticBody2D

var HP = 5
var maxHP = 5
@export var player = 1
var velocity = Vector2(0,0)
var isshield
var distance
var attackrange = 150

func _ready() -> void:
	Manager.add_sound(load("res://Sounds/Domenik is Lazy/rockstar_FCJZ88r.mp3"), tree_exited, 10)
	if player == 1:
		$Sprite2D.modulate = Color(1, 0, 0)
	else:
		$Sprite2D.modulate = Color(0, 0, 1)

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
					$Sprite2D2.look_at(body.global_position)
					if $Attack.time_left == 0:
						$Attack.start(2)
						Manager.spawn("res://Projectiles/Weakcannonball.tscn",$Sprite2D2/Marker2D.global_position,$Sprite2D2.rotation_degrees,player)

func delete():
	pass
