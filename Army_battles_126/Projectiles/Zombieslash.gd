extends Area2D

var speed = 3
var damaged = false
var player = 1

func _ready():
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
			if body.player == 1 and player == 2:
				damaged = true
				body.HP -= 1
				if body.HP <= 0 and not body.get("isshield"):
					if Manager.questtask == 2:
						if body.player == 1:
							Manager.p1deaths += 1
						else:
							Manager.p2deaths += 1
					Manager.spawn("res://Entities/Zombie.tscn", body.global_position, 69, player)
					
					if Manager.cool:
						Manager.add_sound(load("res://Sounds/Important/In Die Futterlucke.mp3"), replacing_by)
						
			if body.player == 2 and player == 1:
				damaged = true
				body.HP -= 1
				if body.HP <= 0 and not body.get("isshield"):
					if Manager.questtask == 2:
						if body.player == 1:
							Manager.p1deaths += 1
						else:
							Manager.p2deaths += 1
					Manager.spawn("res://Entities/Zombie.tscn", body.global_position, 69, player)
					
					if Manager.cool:
						var a = AudioStreamPlayer.new()
						a.stream = load("res://Sounds/Important/In Die Futterlucke.mp3")
						a.autoplay = true
						get_parent().add_child(a)

func _on_timer_timeout():
	queue_free()
