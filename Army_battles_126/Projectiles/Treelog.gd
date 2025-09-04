extends Area2D

var speed = 3
var hits = 0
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
	if hits < 3:
		global_position += Vector2(speed,0).rotated(rotation)

func _on_body_entered(body):
	if body.get("player"):
		if hits < 3:
			if body.player != player:
				hits += 1
				if hits == 3:
					$AnimationPlayer.play("Hit")
				body.HP -= 1
				body.velocity = Vector2(500, 0).rotated(rotation)
				
func _on_timer_timeout():
	if hits < 3:
		hits = 3
		$AnimationPlayer.play("Hit")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
