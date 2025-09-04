extends Node2D

var data := []

func _ready() -> void:
	print("StatCleaner")
	
	if FileAccess.file_exists(StatisticsHandler.statistics_path):
		var file := FileAccess.open(StatisticsHandler.statistics_path, FileAccess.READ)
		data = file.get_var()
		
	var new := []
	
	for round in data:
		var skip = false
		for unit in round["1"]:
			if unit == "Tactitian.tscn":
				skip = true
				
		
		for unit in round["2"]:
			if unit == "Tactitian.tscn":
				skip = true
				
		if not skip:
			new.append(round)
		
		else:
			print("Removed")
	
	var new_file := FileAccess.open(StatisticsHandler.statistics_path, FileAccess.WRITE)
	new_file.store_var(new)
		
		
