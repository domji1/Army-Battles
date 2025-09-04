extends Player

var targetpos = Vector2(1000,100)
var shouldspawn = false
var teamunits = []
var enemyunits = []

func botcontrols():
	enemyunits = []
	for body in $Allunits.get_overlapping_bodies():
		if body.is_in_group("Entity"):
			if body.player != player:
				enemyunits.append(body)
	var nearestunitpos
	if player == 2:
		nearestunitpos = Vector2(-988, 328)
	else:
		nearestunitpos = Vector2(988, 328)
	if enemyunits.size() > 0:
		for unit in enemyunits:
			if nearestunitpos.distance_to(global_position) > unit.global_position.distance_to(global_position):
				nearestunitpos = unit.global_position
	if player == 1:
		targetpos = nearestunitpos + Vector2(-300,0)
	if player == 2:
		targetpos = nearestunitpos + Vector2(300,0)
	if global_position.distance_to(targetpos) < (speed * 4 * get_process_delta_time()) or Manager.get("p" + str(player) + "gold") > 50:
		if Manager.get("p" + str(player) + "gold") > 3:
			shouldspawn = true

func movement():
	velocity = Vector2(0,0)
	if global_position.distance_to(targetpos) > (2 * speed * get_process_delta_time()):
		if global_position.x > targetpos.x:
			velocity.x = -speed
		if global_position.x < targetpos.x:
			velocity.x = speed
		if global_position.y > targetpos.y:
			velocity.y = -speed
		if global_position.y < targetpos.y:
			velocity.y = speed
	move_and_slide()

func spawncontrols():
	if troopactive == false:
		freespot = true
		for body in $Area2D.get_overlapping_bodies():
			if body.is_in_group("Fortress"):
				freespot = false
	if troopactive == true:
		troopactive = false
	else:
		troopactive = true
	if troopactive == true:
		if spawnselected == amountoftroops:
			randomunitcode()
		elif shouldspawn and $Spawnwait.time_left == 0 and Manager.get("p" + str(player) + "gold") >= troops[spawnselected]["cost"]:
			shouldspawn = false
			Manager.set("p" + str(player) + "gold", Manager.get("p" + str(player) + "gold") - troops[spawnselected]["cost"])
			$Spawnwait.start()
			Manager.spawn(troops[spawnselected]["spawn"], global_position, global_rotation_degrees, player, get_parent())
			if randi_range(1, troops[spawnselected]["cost"]) != 1:
				left()
	elif freespot:
		if shouldspawn and $Spawnwait.time_left == 0 and Manager.get("p" + str(player) + "cogs") >= siege[siegeselected]["cost"]:
			Manager.set("p" + str(player) + "cogs", Manager.get("p" + str(player) + "cogs") - siege[siegeselected]["cost"])
			$Spawnwait.start()
			Manager.spawn(siege[siegeselected]["spawn"], global_position, global_rotation_degrees, player, get_parent())
	if get_parent().get("p" + str(player) + "card") != 0:
		Manager.spawn(get_parent().cards[get_parent().get("p" + str(player) + "card")]["scene"], get_parent().get_node("P" + str(player) + "card").global_position, global_rotation_degrees, player, get_parent())
		get_parent().set("p" + str(player) + "card", 0)
	if spawnselected == amountoftroops:
		$Randomunitmarker.visible = true
	else:
		$Randomunitmarker.visible = false
