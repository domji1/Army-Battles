extends StaticBody2D

var HP = 8
var maxHP = 8
@export var player = 1
var isshield = true
var velocity = Vector2(0,0)

func _ready() -> void:
	if player == 1:
		$Sprite2D.modulate = Color(1, 0, 0)
	else:
		$Sprite2D.modulate = Color(0, 0, 1)

func _physics_process(delta: float) -> void:
	$Label.text = str(HP)
	if HP <= 0 and HP != -100:
		if is_in_group("Bomb"):
			Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
		queue_free()

func delete():
	pass


func _on_attack_timeout() -> void:
	$Attack.start(4)
	if player == 1:
		Manager.p1gold += 1
	else:
		Manager.p2gold += 1
	Manager.spawn("res://Effects/Plusgold.tscn",global_position,0,player)
