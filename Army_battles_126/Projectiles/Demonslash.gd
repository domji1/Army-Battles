extends Area2D

var speed = 3.5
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
			if body.player != player:
				damaged = true
				body.HP -= 2


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
