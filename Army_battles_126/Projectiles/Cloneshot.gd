extends Area2D

var speed = 7
var damaged = false
var player = 1

func _ready():
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
func _physics_process(delta):
	if player == 1:
		$Sprite2D.modulate = Color(2, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 2)
	if damaged == false:
		global_position += Vector2(speed,0).rotated(rotation)

func _on_body_entered(body):
	if body.get("player"):
		if damaged == false:
			if body.player == player and not body.is_in_group("Cloned") and not body.get("isshield"):
				if body.get("scenepath"):
					if body.scenepath != "res://Entities/Cloner.tscn":
						_on_timer_timeout()
						body.add_to_group("Cloned")
						Manager.spawn(body.scenepath,body.global_position + Vector2(randf_range(-20,20),randf_range(-20,20)),rotation_degrees,player,null,body.HP)
						await get_tree().create_timer(6).timeout
						if is_instance_valid(body):
							body.queue_free()

func _on_timer_timeout():
	$CollisionShape2D.disabled = true
	if damaged == false:
		damaged = true
		$AnimationPlayer.play("Hit")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
