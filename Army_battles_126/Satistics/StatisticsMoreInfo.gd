extends MarginContainer

var data := []
var current_best: Dictionary
var best_against: Dictionary

func open(unit_data: Dictionary) -> void:
	$BG/MarginContainer/ScrollContainer/VBoxContainer/BestWith/HBoxContainer/Expand.text = "+"
	$BG/MarginContainer/ScrollContainer/VBoxContainer/BestWith/List.hide()
	
	$BG/MarginContainer/ScrollContainer/VBoxContainer/BestAgainst/HBoxContainer/Expand.text = "+"
	$BG/MarginContainer/ScrollContainer/VBoxContainer/BestAgainst/List.hide()
	
	var p1wins := 0
	var p1losses := 0
	var p2wins := 0
	var p2losses := 0
	current_best = {}
	best_against = {}
	data = []
	
	for node in $BG/MarginContainer/ScrollContainer/VBoxContainer/BestWith/List.get_children():
		node.queue_free()
	
	for node in $BG/MarginContainer/ScrollContainer/VBoxContainer/BestAgainst/List.get_children():
		node.queue_free()
	
	var unit_path: String = get_node("/root/Game/Player").troops[unit_data["id"]]["spawn"]
	var unit_path_short = unit_path.replace("res://Entities/", "")
	show()
	
	$BG/MarginContainer/ScrollContainer/VBoxContainer/Header/Title.text = unit_path_short.replace(".tscn", "")
	$BG/MarginContainer/ScrollContainer/VBoxContainer/Header/Icon.texture = load(get_node("/root/Game/Player").troops[get_parent().path_to_id(unit_path_short)]["sprite"])
	
	if FileAccess.file_exists(StatisticsHandler.statistics_path):
		var file := FileAccess.open(StatisticsHandler.statistics_path, FileAccess.READ)
		data = file.get_var()
		
		var iteration: int = 0
		var rate_array: Array = []
		var wins: int = 0
		var losses: int = 0
		
		var p1_rate_array: Array = []
		var p1temp_wins: int = 0
		var p1temp_losses: int = 0
		
		var p2_rate_array: Array = []
		var p2temp_wins: int = 0
		var p2temp_losses: int = 0
		
		for element in data:
			var has_unit: bool = false
			var wining_combo: Array = element[str(element["w"])]
			
			if wining_combo.has(unit_path_short):
				has_unit = true
				wins += 1
				if element["w"] == 1:
					p1wins += 1
					p1temp_wins += 1
				
				else:
					p2wins += 1
					p2temp_wins += 1
					
				for unit in wining_combo:
					if unit != unit_path_short:
						if current_best.has(unit):
							current_best[unit]["wins"] += 1
						
						else:
							current_best[unit] = {"wins": 1, "losses": 0}
							
				var losing_combo: Array = element[str(StatisticsHandler.determine_loser(element["w"]))]
				
				for unit in losing_combo:
					if best_against.has(unit):
						best_against[unit]["losses"] += 1
						
					else:
						best_against[unit] = {"wins": 0, "losses": 1}
			
			var losing_combo: Array = element[str(StatisticsHandler.determine_loser(element["w"]))]
			if losing_combo.has(unit_path_short):
				has_unit = true
				losses += 1
				
				if StatisticsHandler.determine_loser(element["w"]) == 1:
					p1losses += 1
					p1temp_losses += 1
				
				else:
					p2losses += 1
					p2temp_losses += 1
					
				for unit in losing_combo:
					if unit != unit_path_short:
						if current_best.has(unit):
							current_best[unit]["losses"] += 1
						
						else:
							current_best[unit] = {"wins": 0, "losses": 1}
				
				for unit in wining_combo:
					if best_against.has(unit):
						best_against[unit]["wins"] += 1
						
					else:
						best_against[unit] = {"wins": 1, "losses": 0}
			
			if has_unit:
				iteration += 1
				rate_array.append([iteration, (float(wins) / float(wins + losses)) * 100])
				p1_rate_array.append([iteration, (float(p1temp_wins) / float(p1temp_wins + p1temp_losses)) * 100])
				p2_rate_array.append([iteration, (float(p2temp_wins) / float(p2temp_wins + p2temp_losses)) * 100])
		
		$BG/MarginContainer/ScrollContainer/VBoxContainer/Graph.update(rate_array, Vector2.ZERO, Vector2(0, 100))
		$BG/MarginContainer/ScrollContainer/VBoxContainer/Graph.add_line(p1_rate_array, Color(1, 0, 0), true)
		$BG/MarginContainer/ScrollContainer/VBoxContainer/Graph.add_line(p2_rate_array, Color(0, 0, 1), true)
		
		var processed_data := []
		
		for unit in current_best.keys():
			processed_data.append(
				{
					"id": unit,
					"wins": current_best[unit]["wins"],
					"losses": current_best[unit]["losses"],
					"win_rate": float(current_best[unit]["wins"]) / float(current_best[unit]["wins"] + current_best[unit]["losses"]),
				}
			)
		
		processed_data.sort_custom(
			func(a, b): 
			
			if a["win_rate"] != b["win_rate"]:
				return a["win_rate"] > b["win_rate"]
			
			else:
				if a["wins"] == b["wins"]:
					return a["losses"] < b["losses"]
				
				else:
					return a["wins"] > b["wins"]
			
			)
		
		var list: GridContainer = $BG/MarginContainer/ScrollContainer/VBoxContainer/BestWith/List
		
		for index: int in processed_data.size():
			var element: Dictionary = processed_data[index]
			
			add_unit_slot(list, element, index)
			
			
			
		var processed_best_against_data := []
		
		for unit in best_against.keys():
			processed_best_against_data.append(
				{
					"id": unit,
					"losses": best_against[unit]["wins"],
					"wins": best_against[unit]["losses"],
					"win_rate": float(best_against[unit]["losses"]) / float(best_against[unit]["wins"] + best_against[unit]["losses"]),
				}
			)
		
		processed_best_against_data.sort_custom(
			func(a, b): 
			
			if a["win_rate"] != b["win_rate"]:
				return a["win_rate"] > b["win_rate"]
			
			else:
				if a["wins"] == b["wins"]:
					return a["losses"] < b["losses"]
				
				else:
					return a["wins"] > b["wins"]
			
			)
		
		var list2: GridContainer = $BG/MarginContainer/ScrollContainer/VBoxContainer/BestAgainst/List
		
		for index: int in processed_best_against_data.size():
			var element: Dictionary = processed_best_against_data[index]
			
			add_unit_slot(list2, element, index)
		
		$BG/MarginContainer/ScrollContainer/VBoxContainer/Header/P1Wins.text = str(snapped((float(p1wins) / float(p1wins + p1losses)) * 100, 0.01), "%")
		$BG/MarginContainer/ScrollContainer/VBoxContainer/Header/P2Wins.text = str(snapped((float(p2wins) / float(p2wins + p2losses)) * 100, 0.01), "%")

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("exit"):
		hide()

func add_unit_slot(list: GridContainer, element: Dictionary, index: int) -> void:
	var rank := Label.new()
	rank.text = str("#",index + 1)
	list.add_child(rank)
	
	var icon = TextureRect.new()
	icon.texture = load(get_node("/root/Game/Player").troops[get_parent().path_to_id(element["id"])]["sprite"])
	icon.expand_mode = TextureRect.EXPAND_FIT_HEIGHT
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
	icon.custom_minimum_size = Vector2(16, 16)
	list.add_child(icon)

	var rate := Label.new()
	rate.text = str(snapped(element["win_rate"] * 100, 0.01), "%")
	list.add_child(rate)
	
	var wins := Label.new()
	wins.text = str(element["wins"])
	wins.modulate = Color(0, 1, 0)
	list.add_child(wins)
	
	var losses := Label.new()
	losses.text = str(element["losses"])
	losses.modulate = Color(1, 0, 0)
	list.add_child(losses)
