extends StaticBody2D

var HP = 5
var maxHP = 5
@export var player = 1
var isshield = true
var velocity = Vector2(0,0)

func _ready() -> void:
	if player == 1:
		$Sprite2D.modulate = Color(1, 0, 0)
	else:
		$Sprite2D.modulate = Color(0, 0, 1)

func _physics_process(delta: float) -> void:
	if HP <= 0 and HP != -100:
		if is_in_group("Bomb"):
			Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
		if player == 1:
			Manager.p2gold += 10
		else:
			Manager.p1gold += 10
		for i in 10:
			Manager.spawn("res://Effects/Plusgold.tscn",global_position,0,player)
		queue_free()

func delete():
	pass
