extends Area2D

var speed = 3
var damaged = false
var player = 1
var HP 
var shotfrom
var eatentroop
var type
func _ready():
	shotfrom = HP
	type = eatentroop
	$AnimationPlayer.play("Slash")
	if player == 1:
		$Sprite2D.modulate = Color(2, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 2)
func _physics_process(delta):
	if player == 1:
		$Sprite2D.modulate = Color(2, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 2)
	global_position += Vector2(speed,0).rotated(rotation)

func _on_body_entered(body):
	if body.get("player"):
		if damaged == false:
			if body.player != player and body.HP > 0:
				damaged = true
				if body.is_in_group("Entity"):
					if body.scenepath == type:
						body.HP = 0
						Manager.spawn("res://Effects/Grimreaperhit.tscn",body.global_position,0,player)
					else:
						body.HP -= 1
				else:
					body.HP -= 1
				if body.HP <= 0 and body.is_in_group("Entity"):
					if is_instance_valid(shotfrom):
						shotfrom.pickedunit = body.scenepath
					var spritedone = null
					for child in body.get_children():
						if child is Sprite2D and spritedone == null:
							spritedone = child.texture
					if is_instance_valid(shotfrom):
						shotfrom.unitsprite = spritedone

func _on_timer_timeout():
	queue_free()
