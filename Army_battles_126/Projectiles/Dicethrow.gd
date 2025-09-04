extends Node2D

var player = 1

func _ready() -> void:
	if player == 1:
		modulate = Color(1, 0.5, 0.5)
	if player == 2:
		modulate = Color(0.5, 0.5, 1)
	randomize()
	$AnimationPlayer.play("Diceyeet")
	$Die/Label.text = str(randi_range(1,6))
	$Die2/Label.text = str(randi_range(1,6))
	await get_tree().create_timer(0.75 / $AnimationPlayer.speed_scale).timeout
	$Die/Label.text = str(int($Die/Label.text) + int($Die2/Label.text))
	var result = int($Die/Label.text)
	if result == 5:
		for i in 5:
			Manager.spawn("res://Projectiles/Explosion.tscn",$Die.global_position + Vector2(i*25,0).rotated(randf_range(0,1)),0,player)
			await get_tree().create_timer(0.1).timeout
	if result == 3:
		var hitsleft = randi_range(1,4)
		for body in $Area2D.get_overlapping_bodies():
			if body.get("player"):
				if body.player != player:
					if  body.HP > 0 and hitsleft > 0:
						hitsleft -= 1
						body.HP = 0
						Manager.spawn("res://Effects/Discohit.tscn", body.global_position,0,player)
	if result == 6:
		for i in randi_range(2,10):
			Manager.spawn("res://Entities/Minion.tscn",$Die.global_position + Vector2(i*25,0).rotated(rotation),0,player)
			await get_tree().create_timer(0.1).timeout
	if result == 4:
		Manager.spawn("res://Entities/Demon.tscn",$Die.global_position,0,randi_range(1,2))
	if result == 2:
		for body in $Area2D.get_overlapping_bodies():
			if body.is_in_group("Entity"):
				body.global_position = Vector2(randi_range(200 * Manager.gamescale,Manager.center * 2 -200 * Manager.gamescale),randi_range(311.5 * Manager.gamescale - 181.5 * Manager.gamescale, 311.5 * Manager.gamescale + 181.5 * Manager.gamescale))
	if result == 8:
		while randi_range(1,6) != 1:
			if player == 1:
				Manager.p1cogs += 1
				Manager.spawn("res://Effects/Pluscog.tscn",$Die.global_position,0,player)
			else:
				Manager.p2cogs += 1
				Manager.spawn("res://Effects/Pluscog.tscn",$Die.global_position,0,player)
	if result == 10:
		while randi_range(1,10) == 1:
			if player == 1:
				Manager.p1gold += 1
				Manager.spawn("res://Effects/Plusgold.tscn",$Die.global_position,0,player)
			else:
				Manager.p2gold += 1
				Manager.spawn("res://Effects/Plusgold.tscn",$Die.global_position,0,player)
	if result == 7:
		var folder_path = "res://Entities/"
		var dir = DirAccess.open(folder_path)
		if dir == null:
			return
		var scenes = []
		for file_name in dir.get_files():
			if file_name.ends_with(".tscn") or file_name.ends_with(".scn"):
				scenes.append(folder_path + file_name)
		if scenes.size() == 0:
			pass
		else:
			var random_scene = scenes[randi() % scenes.size()]
			Manager.spawn(random_scene,$Die.global_position,rotation_degrees,player)
	if result == 9:
		Manager.spawn("res://Projectiles/Dicethrow.tscn",$Die.global_position,global_rotation_degrees + 160,player)
		Manager.spawn("res://Projectiles/Dicethrow.tscn",$Die.global_position,global_rotation_degrees + 200,player)
	if result == 11:
		Manager.spawn("res://Siegequipment/Defensivestrukture.tscn",$Die.global_position,0,player)
	if result == 12:
		Manager.spawn("res://Events/Warpminesevent.tscn",$Die.global_position,0,player)
func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
