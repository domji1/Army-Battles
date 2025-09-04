extends Area2D

var speed = 6
var player = 1
var HP 

func _ready():
	$CollisionShape2D.scale = Vector2(0.3 + HP * 0.2,0.3 + HP * 0.2)
	$Sprite2D.scale = Vector2(0.3 + HP * 0.2,0.3 + HP * 0.2)
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)

func _physics_process(delta):
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
	global_position += Vector2(speed,0).rotated(rotation)
	if HP == 0:
		$AnimationPlayer.play("Hit")
		speed = 0

func _on_body_entered(body):
	if body.get("player") and HP > 0:
		if body.player == 1 and player == 2 or body.player == 2 and player == 1:
			body.HP -= HP
			if body.HP < 0:
				HP = -body.HP
			else:
				HP = 0

func _on_timer_timeout():
	if HP >= 0:
		HP = 0
		$AnimationPlayer.play("Hit")
		speed = 0


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
