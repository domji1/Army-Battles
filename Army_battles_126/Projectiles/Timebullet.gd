extends Area2D

var speed = 6
var damaged = false
var player = 1
var stuntime = 60

func _ready():
	if player == 1:
		$Sprite2D.modulate = Color(1, 0.5, 0.5)
	if player == 2:
		$Sprite2D.modulate = Color(0.5, 0.5, 1)
func _physics_process(delta):
	$Sprite2D.rotation_degrees += 540 * delta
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
				_on_timer_timeout()
				if body.is_in_group("Entity"):
					await get_tree().process_frame
					if is_instance_valid(body):
						body.get_node("Attack").start(body.get_node("Attack").time_left + stuntime)
						body.get_node("Spawn").start(body.get_node("Spawn").time_left + stuntime)
						if body.get_node("Attack2"):
							body.get_node("Attack2").start(body.get_node("Attack2").time_left + stuntime)
						body.velocity *= 0
						body.get_node("CollisionShape2D").disabled = true
						if body.has_node("Shield"):
							body.get_node("Shield").get_node("CollisionShape2D").disabled = true
						if body.has_node("Shieldcircle"):
							body.get_node("Shieldcircle").get_node("CollisionShape2D").disabled = true
						body.visible = false
						Manager.spawn("res://Effects/Warpminemarker.tscn",body.global_position,0,body.player,null,stuntime)
						await get_tree().create_timer(stuntime).timeout
						if is_instance_valid(body):
							if body.is_in_group("Entity"):
								await get_tree().process_frame
								if is_instance_valid(body):
									body.visible = true
									if body.has_node("CollisionShape2D"):
										body.get_node("CollisionShape2D").disabled = false
									if body.get_node("Shield"):
										body.get_node("Shield").get_node("CollisionShape2D").disabled = false
									if body.get_node("Shieldcircle"):
										body.get_node("Shieldcircle").get_node("CollisionShape2D").disabled = false
func _on_timer_timeout():
	if damaged == false:
		damaged = true
		$AnimationPlayer.play("Hit")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	$CollisionShape2D.disabled = true
	await get_tree().create_timer(stuntime + 1).timeout
	queue_free()
