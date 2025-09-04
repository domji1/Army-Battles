extends Area2D

var speed = 3.5
var damaged = false
var player = 1

func _ready():
	pass
func _physics_process(delta):
	$Sprite2D.rotation_degrees += 360 * delta
	if damaged == false:
		global_position += Vector2(speed,0).rotated(rotation)

func _on_body_entered(body):
	if body.get("player"):
		if damaged == false:
			if body.player == 1 and player == 2 or body.player == 2 and player == 1:
				damaged = true
				$AnimationPlayer.play("Hit")
				body.HP -= 5

func _on_timer_timeout():
	if damaged == false:
		damaged = true
		$AnimationPlayer.play("Hit")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
