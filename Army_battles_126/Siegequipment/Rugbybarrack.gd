extends StaticBody2D

var HP = 1
var maxHP = 1
@export var player = 1
var isshield = true
var velocity = Vector2(0,0)

func _ready() -> void:
	if Manager.cool:
		Manager.add_sound(load("res://Sounds/Domenik is Lazy/cyberpunk_kahni.mp3"), tree_exited, 24)
	if player == 1:
		$Sprite2D.modulate = Color(1, 0, 0)
	else:
		$Sprite2D.modulate = Color(0, 0, 1)
		global_rotation_degrees += 180

func _physics_process(delta: float) -> void:
	if HP <= 0 and HP != -100:
		if is_in_group("Bomb"):
			Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
		queue_free()

func delete():
	pass

func _on_attack_timeout() -> void:
	$Attack.start(8)
	Manager.spawn("res://Entities/Rugbyplayer.tscn",$Marker2D.global_position,0,player)
