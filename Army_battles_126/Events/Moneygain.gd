extends Node2D

var amountofunits = 0

func _ready() -> void:
	Manager.add_sound(load("res://Sounds/Important/lets-go-gambling-phonk.mp3"), tree_exited, 0)
	$AnimationPlayer.play("Dance")
	await get_tree().create_timer(2).timeout
	Manager.p1gold += 50
	Manager.p2gold += 50


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
