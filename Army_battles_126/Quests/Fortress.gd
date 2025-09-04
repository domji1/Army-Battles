extends StaticBody2D

var HP = 20
var maxHP = 20
var player = 1
var isshield = true
var velocity = Vector2(0,0)

func _ready() -> void:
	if player == 1:
		modulate = Color(1, 0, 0)
	else:
		modulate = Color(0, 0, 1)

func _physics_process(delta: float) -> void:
	$Label.text = str(HP)
	if HP <= 0 and HP != -100:
		if player == 1:
			get_tree().call_group("Questcreator","questcompleted2")
		else:
			get_tree().call_group("Questcreator","questcompleted1")
		if is_in_group("Bomb"):
			Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
		get_tree().call_group("Fortress","delete")

func delete():
	queue_free()
