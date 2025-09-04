extends StaticBody2D

var collected_money: int = 0: 
	set(new_value):
		collected_money = new_value
		$Value.text = str(collected_money)
		
		if collected_money >= max_money:
			collected_money -= 1
			Manager.set("p%sgold" % str(player), Manager.get("p%sgold" % str(player)) + 1) #p2gold += 1
			Manager.spawn("res://Effects/Plusgold.tscn",global_position,0,player)
		
var max_money: int = 4

var HP = 4
var maxHP = 4
@export var player = 1
var velocity = Vector2(0,0)
var isshield
var distance
var attackrange = 240

func _ready() -> void:
	Manager.add_sound(load("res://Sounds/No/not-like-us-sting.mp3"), tree_exited, 20)
	if player == 1:
		$Sprite2D.modulate = Color(1.2, 0, 0)
	else:
		$Sprite2D.modulate = Color(0, 0, 1.2)

func _physics_process(delta: float) -> void:
	if HP <= 0 and HP != -100:
		if is_in_group("Bomb"):
			Manager.spawn("res://Projectiles/Explosion.tscn",global_position,2,player)
		
		die()
		queue_free()
	attack()

func attack():
	distance = 100000
	for body in $Area2D.get_overlapping_bodies():
		if body.get("player"):
			if body.player != player:
				if global_position.distance_to(body.global_position) < attackrange:
					if $Attack.time_left == 0:
						$Attack.start(2.6)
						
						var line := Line2D.new()
						line.width = 5
						line.modulate = $Sprite2D.modulate
						get_parent().add_child(line)
						line.add_point(global_position)
						line.add_point(body.global_position)
						var tween := get_tree().create_tween()
						tween.tween_property(line, "width", 0, 0.4)
						tween.finished.connect(line.queue_free)
						body.HP -= 1
						if body.HP == 0 and not body.get("isshield"):
							collected_money += 1

func delete():
	pass

func die() -> void:
	for i in collected_money:
		if player == 1:
			Manager.p2gold += 1
			Manager.spawn("res://Effects/Plusgold.tscn",global_position,0,2)
		else:
			Manager.p1gold += 1
			Manager.spawn("res://Effects/Plusgold.tscn",global_position,0,1)
