extends Area2D

var speed = 6
var damaged = false
var player = 1

func _ready():
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
func _physics_process(delta):
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
	if damaged == false:
		global_position += Vector2(speed,0).rotated(rotation)
	
func _on_body_entered(body):
	if body.get("player"):
		if damaged == false:
			if body.player != player:
				damaged = true
				$AnimationPlayer.play("Hit")
				body.velocity = Vector2(-700,0).rotated(rotation)
				body.get_node("Attack").start(body.get_node("Attack").time_left + 0.4)
				if body.get_node("Attack2"):
					body.get_node("Attack2").start(body.get_node("Attack2").time_left + 0.4)

func _on_timer_timeout():
	if damaged == false:
		damaged = true
		$AnimationPlayer.play("Hit")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
