extends StaticBody2D

@export var HP = 8
@export var maxHP = 8
@export var player = 1
var isshield = true
var velocity = Vector2(0,0)


func _physics_process(delta: float) -> void:
	if player == 1:
		$Sprite2D.modulate = Color(0.8, 0.2, 0.2)
	else:
		$Sprite2D.modulate = Color(0.2, 0.2, 0.8)
	if HP <= 0 and HP != -100:
		if is_in_group("Bomb"):
			Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
		queue_free()

func delete():
	pass
