extends Area2D

var speed = 6
var player = 1

func _ready():
	if player == 1:
		$Sprite2D.modulate = Color(1.3, 0, 0)
	if player == 2:
		$Sprite2D.modulate = Color(0, 0, 1.3)

func _physics_process(delta):
	global_position += Vector2(speed,0).rotated(rotation)

func _on_body_entered(body):
	if body.get("player"):
		if body.player != player:
			body.HP -= 1

func _on_timer_timeout():
	$AnimationPlayer.play("Hit")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
