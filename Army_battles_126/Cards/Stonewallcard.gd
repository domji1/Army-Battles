extends Sprite2D

var player = 1

func _ready() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", Vector2(Manager.center, 330*Manager.gamescale), 0.5)
	if player == 1:
		var tween2 = get_tree().create_tween()
		tween2.tween_property(self, "rotation_degrees", 90, 0.5)
	else:
		var tween2 = get_tree().create_tween()
		tween2.tween_property(self, "rotation_degrees", -90, 0.5)
	await tween.finished
	Manager.spawn("res://Entities/Sandbag.tscn",Vector2(Manager.center,15 * Manager.gamescale),0,player)
	Manager.spawn("res://Entities/Sandbag.tscn",Vector2(Manager.center,115 * Manager.gamescale),0,player)
	Manager.spawn("res://Entities/Sandbag.tscn",Vector2(Manager.center,215 * Manager.gamescale),0,player)
	Manager.spawn("res://Entities/Sandbag.tscn",Vector2(Manager.center,315 * Manager.gamescale),0,player)
	Manager.spawn("res://Entities/Sandbag.tscn",Vector2(Manager.center,415 * Manager.gamescale),0,player)
	Manager.spawn("res://Entities/Sandbag.tscn",Vector2(Manager.center,515 * Manager.gamescale),0,player)
	Manager.spawn("res://Entities/Sandbag.tscn",Vector2(Manager.center,615 * Manager.gamescale),0,player)
	var tween4 = get_tree().create_tween()
	tween4.tween_property(self, "scale", Vector2(32, 0), 0.5)
	var tween3 = get_tree().create_tween()
	tween3.tween_property(self, "modulate", Color(1,1,1,0), 0.5)
	await tween3.finished
	queue_free()
