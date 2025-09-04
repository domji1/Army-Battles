extends Panel
class_name StatisticsScreen


var excluded := ["Name", "Rate", "Score", "Wins", "Losses", "Rounds", "Price"]

var data := []
var unit_wins := {}
var unit_losses := {}
var total_unit_data := []

var p1_wins := 0
var p2_wins := 0

var filter_id = 1

func _ready() -> void:
	scale = Vector2(Manager.gamescale, Manager.gamescale)
	get_tree().paused = true
	
	show_win_rate()
	setup_time_metrics()

func show_win_rate() -> void:
	if FileAccess.file_exists(StatisticsHandler.statistics_path):
		var file := FileAccess.open(StatisticsHandler.statistics_path, FileAccess.READ)
		data = file.get_var()
	
	var round_length_data := []
	var round_index := 0
	
	for element in data:
		round_index += 1
		round_length_data.append([round_index, element["t"]])
		#if element["t"] == 32:
			#print(element)
		
		if element["w"] == 1:
			p1_wins += 1
			for unit in element["1"]:
				var id = path_to_id(unit)
				if unit_wins.has(id):
					unit_wins[id] += 1
				
				else:
					unit_wins[id] = 1
			
			for unit in element["2"]:
				var id = path_to_id(unit)
				if unit_losses.has(id):
					unit_losses[id] += 1
				
				else:
					unit_losses[id] = 1
		
		else:
			p2_wins += 1
			for unit in element["2"]:
				var id = path_to_id(unit)
				if unit_wins.has(id):
					unit_wins[id] += 1
				
				else:
					unit_wins[id] = 1
			
			for unit in element["1"]:
				var id = path_to_id(unit)
				if unit_losses.has(id):
					unit_losses[id] += 1
				
				else:
					unit_losses[id] = 1
		
		if round_index == data.size():
			update_round_inspect(element)
			
	$MarginContainer/ScrollContainer/VBoxContainer/Title.text += str(p1_wins) + "/" + str(p2_wins) + "  Total: " + str(p1_wins + p2_wins)
	$MarginContainer/ScrollContainer/VBoxContainer/TimePlayed/Graph.update(round_length_data)
	
	$MarginContainer/ScrollContainer/VBoxContainer/Rounds/RoundsSlider.max_value = p1_wins + p2_wins
	$MarginContainer/ScrollContainer/VBoxContainer/Rounds/RoundsSlider.value = p1_wins + p2_wins
	$MarginContainer/ScrollContainer/VBoxContainer/Rounds/Max.text = str(p1_wins + p2_wins)
	
	list_players(data)
	
	var dict = {}
	for unit in unit_wins.keys():
		dict[unit] = {"id": unit, "wins": unit_wins[unit], "losses": 0, "rounds": unit_wins[unit], "score": unit_wins[unit], "rate": 1.0, "price": get_node("/root/Game/Player").troops[unit]["cost"]}
	
	for unit in unit_losses.keys():
		if dict.has(unit):
			dict[unit]["losses"] = unit_losses[unit]
			dict[unit]["score"] = unit_wins[unit] - unit_losses[unit]
			dict[unit]["rate"] = float(dict[unit]["wins"]) / (float(dict[unit]["losses"]) + float(dict[unit]["wins"]))
			dict[unit]["rounds"] = dict[unit]["wins"] + dict[unit]["losses"]
		
		else:
			#if get_node("/root/Game/Player").troops[unit].has("alias"):
				#dict[unit] = {"id": unit, "wins": 0, "losses": unit_losses[unit], "score": -unit_losses[unit], "rate": 0, "price": get_node("/root/Game/Player").troops[unit]["cost"], "alias": get_node("/root/Game/Player").troops[unit]["alias"]}
			#else:
			dict[unit] = {"id": unit, "wins": 0, "losses": unit_losses[unit], "rounds": unit_losses[unit], "score": -unit_losses[unit], "rate": 0, "price": get_node("/root/Game/Player").troops[unit]["cost"]}
			
	for element in dict.values():
		total_unit_data.append(element)
	
	total_unit_data.sort_custom(func(a, b): return a["rate"] > b["rate"])
	
	update_wins("", total_unit_data)

func path_to_id(unit: String) -> int:
	if unit == "RandomUnit.tscn":
		for num in get_node("/root/Game/Player").troops.keys():
			var info = get_node("/root/Game/Player").troops[num]
			if info.has("random"):
				get_node("/root/Game/Player").troops[num]["scene"] = "res://Entities/RandomUnit.tscn"
				get_node("/root/Game/Player").troops[num]["icon"] = load("res://Sprites/Questionmark.png")
				return num
	
	unit = "res://Entities/" + unit
	
	for num in get_node("/root/Game/Player").troops.keys():
		var info = get_node("/root/Game/Player").troops[num]
		if info["spawn"] == unit:
			return num
			
	return 0

func clean_up_random() -> void:
	for num in get_node("/root/Game/Player").troops.keys():
		var info = get_node("/root/Game/Player").troops[num]
		if info.has("random"):
			get_node("/root/Game/Player").troops[num]["spawn"] = "res://Entities/RandomUnit.tscn"
			get_node("/root/Game/Player").troops[num]["sprite"] = "res://Sprites/Questionmark.png"
			get_node("/root/Game/Player").troops[num]["price"] = 1000
			get_node("/root/Game/Player").troops[num]["cost"] = 1000

func update_wins(search = "", in_between_data: Array = []) -> void:
	clean_up_random()
	
	for node in $MarginContainer/ScrollContainer/VBoxContainer/UnitWins.get_children():
		if excluded.has(node.name) == false and node.name != "Texture" and node.name != "More" and node.name != "Trend":
			node.queue_free()
		
	if filter_id == 0:
		in_between_data.sort_custom(func(a, b): return get_node("/root/Game/Player").troops[a["id"]]["spawn"] < get_node("/root/Game/Player").troops[b["id"]]["spawn"])
	
	elif filter_id == 1:
		in_between_data.sort_custom(func(a, b): return a["rate"] > b["rate"])
		
	elif filter_id == 2:
		in_between_data.sort_custom(func(a, b): return a["score"] > b["score"])
		
	elif filter_id == 3:
		in_between_data.sort_custom(func(a, b): return a["wins"] > b["wins"])
	
	elif filter_id == 4:
		in_between_data.sort_custom(func(a, b): return a["losses"] > b["losses"])
	
	elif filter_id == 5:
		in_between_data.sort_custom(func(a, b): return a["rounds"] > b["rounds"])
	
	elif filter_id == 6:
		in_between_data.sort_custom(func(a, b): return a["price"] > b["price"])
		
	
	
	
	
	var filtered_data := []
	if search == "":
		filtered_data = in_between_data
	
	else:
		for element in in_between_data:
			if get_node("/root/Game/Player").troops[element["id"]].has("alias"):
				if get_node("/root/Game/Player").troops[element["id"]]["alias"].findn(search) != -1:
					filtered_data.append(element)
					continue
			
			if get_node("/root/Game/Player").troops[element["id"]]["spawn"].findn(search) != -1:
				filtered_data.append(element)
	
	for element in filtered_data:
		var container = $MarginContainer/ScrollContainer/VBoxContainer/UnitWins #= HBoxContainer.new()
		var icon = TextureRect.new()
		icon.texture = load(get_node("/root/Game/Player").troops[element["id"]]["sprite"])
		icon.expand_mode = TextureRect.EXPAND_FIT_HEIGHT
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
		icon.custom_minimum_size = Vector2(16, 16)
		container.add_child(icon)
		
		var rate = Label.new()
		rate.autowrap_mode = TextServer.AUTOWRAP_OFF
		rate.text = "     " + str(snapped(element["rate"] * 100, 0.1)) + "%"
		container.add_child(rate)
		
		var score = Label.new()
		score.autowrap_mode = TextServer.AUTOWRAP_OFF
		if element["score"] < 0:
			score.modulate = Color(1, 0, 0)
			score.text = "   " + str(element["score"])
		elif element["score"] > 0:
			score.text = "   +" + str(element["score"])
			score.modulate = Color(0, 1, 0)
		
		else:
			score.text = "   " + str(element["score"])
			
		container.add_child(score)
		
		var win = Label.new()
		win.autowrap_mode = TextServer.AUTOWRAP_OFF
		win.text = "                " + str(element["wins"])
		win.modulate = Color(0, 1, 0)
		container.add_child(win)
		
		var loss = Label.new()
		loss.autowrap_mode = TextServer.AUTOWRAP_OFF
		loss.text = "   " + str(element["losses"])
		loss.modulate = Color(1, 0, 0)
		container.add_child(loss)
		
		var rounds = Label.new()
		rounds.autowrap_mode = TextServer.AUTOWRAP_OFF
		rounds.text = "   " + str(element["rounds"])
		container.add_child(rounds)
		
		var price = Label.new()
		price.autowrap_mode = TextServer.AUTOWRAP_OFF
		price.text = "         " + str(element["price"], "         ")
		price.modulate = Color(0.995, 0.641, 0)
		container.add_child(price)
		
		var button = Button.new()
		button.text = "More"
		button.pressed.connect($MoreInfo.open.bind(element))
		button.focus_mode = Control.FOCUS_NONE
		container.add_child(button)
		
		var trend = TextureRect.new()
		#trend.texture = load(get_node("/root/Game/Player").troops[element["id"]]["sprite"])
		trend.expand_mode = TextureRect.EXPAND_FIT_HEIGHT
		trend.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
		trend.custom_minimum_size = Vector2(16, 16)
		container.add_child(trend)
		
		#$MarginContainer/ScrollContainer/VBoxContainer/UnitWins.add_child(container)

func _on_search_text_changed(new_text: String) -> void:
	update_wins($MarginContainer/ScrollContainer/VBoxContainer/Search.text, total_unit_data)

func change_filter() -> void:
	update_wins($MarginContainer/ScrollContainer/VBoxContainer/Search.text, total_unit_data)
	
	for button_name in excluded:
		$MarginContainer/ScrollContainer/VBoxContainer/UnitWins.get_node(button_name).disabled = false
	#for button: Button in $MarginContainer/ScrollContainer/VBoxContainer/Sort.get_children():
		#button.disabled = false
	
	$MarginContainer/ScrollContainer/VBoxContainer/UnitWins.get_child(filter_id).disabled = true

func _on_name_pressed() -> void:
	filter_id = 0
	change_filter()

func _on_rate_pressed() -> void:
	filter_id = 1
	change_filter()

func _on_wins_pressed() -> void:
	filter_id = 3
	change_filter()

func _on_losses_pressed() -> void:
	filter_id = 4
	change_filter()

func _on_rounds_pressed() -> void:
	filter_id = 5
	change_filter()

func _on_score_pressed() -> void:
	filter_id = 2
	change_filter()

func setup_time_metrics() -> void:
	var time_array := []
	var p1time_array := []
	var p2time_array := []
	var total_time := 0
	
	for element in data:
		time_array.append(element["t"])
		total_time += element["t"]
		
		if element["w"] == 1:
			p1time_array.append(element["t"])
		
		else:
			p2time_array.append(element["t"])
	
	$MarginContainer/ScrollContainer/VBoxContainer/TimePlayed/TimeLabel.text = "
Total time played: %s
Average round duration: %s

Shortest  round: %s
Longest round: %s

Player 1: 
%s - %s    
Average length: %s

Player 2: 
%s - %s    
Average length: %s
	" % [
		pretty_time(total_time), 
		pretty_time(int(total_time / len(time_array))), 
		
		pretty_time(time_array.min()), 
		pretty_time(time_array.max()),
		
		pretty_time(p1time_array.min()),
		pretty_time(p1time_array.max()),
		pretty_time(avg(p1time_array)),
		
		pretty_time(p2time_array.min()),
		pretty_time(p2time_array.max()),
		pretty_time(avg(p2time_array)),
		]

func pretty_time(time: int) -> String:
	var years := 0
	var months := 0
	var weeks := 0
	var days := 0
	var hours := 0
	var minutes := 0
	
	while time >= 31536000:
		years += 1
		time -= 31536000
	
	while time >= 2592000:
		months += 1
		time -= 2592000
	
	while time >= 604800:
		weeks += 1
		time -= 604800
	
	while time >= 86400:
		days += 1
		time -= 86400
	
	while time >= 3600:
		hours += 1
		time -= 3600
	
	while time >= 60:
		minutes += 1
		time -= 60
	
	var result := ""
	if years > 0:
		result += str(years, "Y  ")
	
	if months > 0:
		result += str(months, "M  ")
	
	if weeks > 0:
		result += str(weeks, "W  ")
	
	if days > 0:
		result += str(days, "d  ")
	
	if hours > 0:
		result += str(hours, "h  ")
	
	if minutes > 0:
		result += str(minutes, "m  ")
	
	if time > 0:
		result += str(time, "s")
	
	return result

func _on_price_pressed() -> void:
	filter_id = 6
	change_filter()

func _on_expand_best_with_pressed() -> void:
	var expand = $MoreInfo/BG/MarginContainer/ScrollContainer/VBoxContainer/BestWith/HBoxContainer/Expand
	if expand.text == "+":
		expand.text = "-"
	
	else:
		expand.text = "+"
	
	$MoreInfo/BG/MarginContainer/ScrollContainer/VBoxContainer/BestWith/List.visible = !$MoreInfo/BG/MarginContainer/ScrollContainer/VBoxContainer/BestWith/List.visible
	
func _on_expand_best_against_pressed() -> void:
	var expand = $MoreInfo/BG/MarginContainer/ScrollContainer/VBoxContainer/BestAgainst/HBoxContainer/Expand
	if expand.text == "+":
		expand.text = "-"
	
	else:
		expand.text = "+"
	
	$MoreInfo/BG/MarginContainer/ScrollContainer/VBoxContainer/BestAgainst/List.visible = !$MoreInfo/BG/MarginContainer/ScrollContainer/VBoxContainer/BestAgainst/List.visible

func avg(data: Array) -> float:
	var total: int = 0
	
	for i in data:
		total += i
		
	return float(total / data.size())

func get_player_name(id: int) -> String:
	if id == 1:
		return "Nestor"
	
	elif id == 2:
		return "Dumenik"
	
	return "tie"

func list_players(data: Array) -> void:
	var p1_win_streak := 0
	var p1_best_win_streak := 0
	
	var p2_win_streak := 0
	var p2_best_win_streak := 0
	
	var index := 0
	
	var current_p1_wins := 0
	var current_p1_losses := 0
	var p1_data := []
	
	var current_p2_wins := 0
	var current_p2_losses := 0
	var p2_data := []
	
	for element: Dictionary in data:
		index += 1
		
		if element.w == 1:
			current_p1_wins += 1
			current_p2_losses += 1
			
			p1_win_streak += 1
			p2_win_streak = 0
			
			if p1_win_streak > p1_best_win_streak:
				p1_best_win_streak = p1_win_streak
		
		elif element.w == 2:
			current_p2_wins += 1
			current_p1_losses += 1
			
			p2_win_streak += 1
			p1_win_streak = 0
			
			if p2_win_streak > p2_best_win_streak:
				p2_best_win_streak = p2_win_streak
		
		if index > 10:
			p1_data.append([index, snapped(float(current_p1_wins) / float(current_p1_wins + current_p1_losses), 0.01) * 100])
			p2_data.append([index, snapped(float(current_p2_wins) / float(current_p2_wins + current_p2_losses), 0.01) * 100])
	
	var streak_winner = 0
	var winning_streak = 0
	
	if p1_best_win_streak > p2_best_win_streak:
		streak_winner = 1
		winning_streak = p1_best_win_streak
	
	elif p1_best_win_streak < p2_best_win_streak:
		streak_winner = 2
		winning_streak = p2_best_win_streak
	
	else:
		streak_winner = 0
		winning_streak = p1_best_win_streak
	
	
	$MarginContainer/ScrollContainer/VBoxContainer/Wins/WinsLabel.text = "
Player 1:
Win Rate: %s
Wins: %s
Current Streak: %s rounds
Longest Streak: %s rounds

Player 2:
Win Rate: %s
Wins: %s
Current Streak: %s rounds
Longest Streak: %s rounds

Historical: 
Longest Streak: %s by %s
	" % [
		str(snapped(float((p1_wins) / float(p1_wins + p2_wins)) * 100, 0.01), "%"),
		str(p1_wins),
		str(p1_win_streak),
		str(p1_best_win_streak),
		
		str(snapped(float((p2_wins) / float(p1_wins + p2_wins)) * 100, 0.01), "%"),
		str(p2_wins),
		str(p2_win_streak),
		str(p2_best_win_streak),
		
		str(winning_streak),
		get_player_name(streak_winner),
	]
	
	$MarginContainer/ScrollContainer/VBoxContainer/Wins/Graph.update(p1_data, Vector2.ZERO, Vector2(0, 100), Color(1, 0, 0), true, true)
	$MarginContainer/ScrollContainer/VBoxContainer/Wins/Graph.add_line(p2_data, Color(0, 0, 1))
	
	$MarginContainer/ScrollContainer/VBoxContainer/StreakGraph.setup(data)

func _on_rounds_slider_value_changed(value: float) -> void:
	$MarginContainer/ScrollContainer/VBoxContainer/Rounds/Max.text = str(value)
	var round_index := 0
	
	var local_unit_wins: Dictionary
	var local_unit_losses: Dictionary
	var time: String = ""
	
	for element in data:
		round_index += 1
		if round_index > value:
			break
		
		if element["w"] == 1:
			p1_wins += 1
			for unit in element["1"]:
				var id = path_to_id(unit)
				if local_unit_wins.has(id):
					local_unit_wins[id] += 1
				
				else:
					local_unit_wins[id] = 1
			
			for unit in element["2"]:
				var id = path_to_id(unit)
				if local_unit_losses.has(id):
					local_unit_losses[id] += 1
				
				else:
					local_unit_losses[id] = 1
		
		else:
			p2_wins += 1
			for unit in element["2"]:
				var id = path_to_id(unit)
				if local_unit_wins.has(id):
					local_unit_wins[id] += 1
				
				else:
					local_unit_wins[id] = 1
			
			for unit in element["1"]:
				var id = path_to_id(unit)
				if local_unit_losses.has(id):
					local_unit_losses[id] += 1
				
				else:
					local_unit_losses[id] = 1
		
		if round_index == value:
			update_round_inspect(element)
			if element.has("d"):
				time = str(Manager.pretty_data_unix(element["d"] + StatisticsHandler.start_date))
			
			else:
				time = str("Before ", Manager.pretty_data_unix(StatisticsHandler.start_date))
	
	$MarginContainer/ScrollContainer/VBoxContainer/Rounds/Date.text = time
	
	var dict = {}
	for unit in local_unit_wins.keys():
		dict[unit] = {"id": unit, "wins": local_unit_wins[unit], "losses": 0, "rounds": local_unit_wins[unit], "score": local_unit_wins[unit], "rate": 1.0, "price": get_node("/root/Game/Player").troops[unit]["cost"]}
	
	for unit in local_unit_losses.keys():
		if dict.has(unit):
			dict[unit]["losses"] = local_unit_losses[unit]
			dict[unit]["score"] = local_unit_wins[unit] - local_unit_losses[unit]
			dict[unit]["rate"] = float(dict[unit]["wins"]) / (float(dict[unit]["losses"]) + float(dict[unit]["wins"]))
			dict[unit]["rounds"] = dict[unit]["wins"] + dict[unit]["losses"]
		
		else:
			#if get_node("/root/Game/Player").troops[unit].has("alias"):
				#dict[unit] = {"id": unit, "wins": 0, "losses": local_unit_losses[unit], "score": -local_unit_losses[unit], "rate": 0, "price": get_node("/root/Game/Player").troops[unit]["cost"], "alias": get_node("/root/Game/Player").troops[unit]["alias"]}
			#else:
			dict[unit] = {"id": unit, "wins": 0, "losses": local_unit_losses[unit], "rounds": local_unit_losses[unit], "score": -local_unit_losses[unit], "rate": 0, "price": get_node("/root/Game/Player").troops[unit]["cost"]}
	
	total_unit_data = []
	
	for element in dict.values():
		total_unit_data.append(element)
	
	total_unit_data.sort_custom(func(a, b): return a["rate"] > b["rate"])
	
	update_wins($MarginContainer/ScrollContainer/VBoxContainer/Search.text, total_unit_data)

func _on_rounds_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		_on_rounds_slider_value_changed($MarginContainer/ScrollContainer/VBoxContainer/Rounds/RoundsSlider.value)

func rounds_slider_update(value: float) -> void:
	$MarginContainer/ScrollContainer/VBoxContainer/Rounds/Max.text = str(value)

func update_round_inspect(data: Dictionary) -> void:
	for node: Node in $MarginContainer/ScrollContainer/VBoxContainer/RoundInspect.get_children():
		node.queue_free()
	
	for unit: String in data["1"]:
		var icon = TextureRect.new()
		icon.texture = load(get_node("/root/Game/Player").troops[path_to_id(unit)]["sprite"])
		icon.expand_mode = TextureRect.EXPAND_FIT_HEIGHT
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
		icon.custom_minimum_size = Vector2(64, 64)
		icon.modulate = Color(1, 0.5, 0.5)
		$MarginContainer/ScrollContainer/VBoxContainer/RoundInspect.add_child(icon)
	
	var space1 := VSeparator.new()
	space1.add_theme_constant_override("separation", 20)
	space1.add_theme_stylebox_override("separator", StyleBoxEmpty.new())
	$MarginContainer/ScrollContainer/VBoxContainer/RoundInspect.add_child(space1)
	
	for unit: String in data["2"]:
		var icon = TextureRect.new()
		icon.flip_h = true
		icon.texture = load(get_node("/root/Game/Player").troops[path_to_id(unit)]["sprite"])
		icon.expand_mode = TextureRect.EXPAND_FIT_HEIGHT
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
		icon.custom_minimum_size = Vector2(64, 64)
		icon.modulate = Color(0.5 , 0.5, 1)
		$MarginContainer/ScrollContainer/VBoxContainer/RoundInspect.add_child(icon)
	
	var space2 := VSeparator.new()
	space2.add_theme_constant_override("separation", 40)
	space2.add_theme_stylebox_override("separator", StyleBoxEmpty.new())
	$MarginContainer/ScrollContainer/VBoxContainer/RoundInspect.add_child(space2)
	
	var winner = TextureRect.new()
	winner.texture = load("res://Satistics/Icons/Trophy.png")
	winner.expand_mode = TextureRect.EXPAND_FIT_HEIGHT
	winner.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
	winner.custom_minimum_size = Vector2(64, 64)
	if data["w"] == 1:
		winner.modulate = Color(1, 0.5, 0.5)
	
	else:
		winner.modulate = Color(0.5 , 0.5, 1)
	$MarginContainer/ScrollContainer/VBoxContainer/RoundInspect.add_child(winner)
	
	if FileAccess.file_exists("res://Satistics/MapIcons/%s.png" % data["m"]):
		var map = TextureRect.new()
		map.texture = load("res://Satistics/MapIcons/%s.png" % data["m"])
		map.expand_mode = TextureRect.EXPAND_FIT_HEIGHT
		map.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
		map.custom_minimum_size = Vector2(64, 64)
		$MarginContainer/ScrollContainer/VBoxContainer/RoundInspect.add_child(map)
	
	var length = Label.new()
	length.autowrap_mode = TextServer.AUTOWRAP_OFF
	length.text = "   " + str(pretty_time(data["t"])) + "   "
	$MarginContainer/ScrollContainer/VBoxContainer/RoundInspect.add_child(length)
		
		

func _on_show_round_pressed() -> void:
	$MarginContainer/ScrollContainer/VBoxContainer/RoundInspect.visible = !$MarginContainer/ScrollContainer/VBoxContainer/RoundInspect.visible
	
	if $MarginContainer/ScrollContainer/VBoxContainer/RoundInspect.visible:
		$MarginContainer/ScrollContainer/VBoxContainer/Rounds/ShowRound.text = "-"
	
	else:
		$MarginContainer/ScrollContainer/VBoxContainer/Rounds/ShowRound.text = "+"
