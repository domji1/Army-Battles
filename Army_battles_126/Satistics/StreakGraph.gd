extends Graph

func setup(data: Array) -> void:
	var result: Array
	var index: int = 0
	
	var streak_owner: int = 0
	var streak: int = 0
	
	for point: Dictionary in data:
		index += 1
		
		if point["w"] == streak_owner:
			streak += 1
		
		else:
			streak_owner = point["w"]
			streak = 1
		
		if streak_owner == 1:
			result.append([index, streak])
		
		elif streak_owner == 2:
			result.append([index, -streak])
	
	if streak_owner == 1:
		update(result, Vector2.ZERO, Vector2.ZERO, Color(1, 0, 0), true, true)
	
	else:
		update(result, Vector2.ZERO, Vector2.ZERO, Color(0.263, 0.944, 1), true, true)
