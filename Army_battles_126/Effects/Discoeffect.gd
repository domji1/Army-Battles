extends Sprite2D

var number
var theonetoshine

func _ready() -> void:
	number = randf_range(0,1)
	$AnimationPlayer.play("Disco")

func _on_area_2d_body_entered(body: Node2D) -> void:
	update()

func _on_area_2d_body_exited(body: Node2D) -> void:
	update()

func update():
	theonetoshine = true
	for body in $Area2D.get_overlapping_bodies():
		if body.get("scenepath"):
			if body.scenepath == "res://Entities/Discoball.tscn":
				if body.get_node("Discoeffect").number > number:
					theonetoshine = false
	if theonetoshine == true:
		show()
	else:
		hide()
