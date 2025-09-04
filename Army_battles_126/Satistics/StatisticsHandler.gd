extends Node

var statistics_path = "user://statistics.txt"

const start_date: int = 1740144924

#func _ready() -> void:
	#print("Statistics Online")

func game_over(winner: int) -> void:
	if get_node("/root/Game/Player").testing or get_node("/root/Game/Player2").testing:
		return
	  
	var new_entry := {
		"1": get_node("/root/Game/Player").get_combo_array(),  # Combo 1
		"2": get_node("/root/Game/Player2").get_combo_array(), # Combo 2
		"w": winner, # Winner
		"t": int(Time.get_unix_time_from_system() - get_node("/root/Game").start_time), # Time
		"m": get_node("/root/Game").map_id,   # Map
		"s": Manager.gamescale, # Scale
		"d": int(Time.get_unix_time_from_system() - start_date),
	}
	#print(new_entry)
	
	var existing_data = []
	
	if FileAccess.file_exists(statistics_path):
		var file := FileAccess.open(statistics_path, FileAccess.READ)
		#print(file.get_var())
		existing_data = file.get_var()
	
	existing_data.append(new_entry)
	
	var file := FileAccess.open(statistics_path, FileAccess.WRITE)
	file.store_var(existing_data)
	#print(existing_data)
	
	print(new_entry)

func determine_loser(winner: int)  -> int:
	if winner == 1:
		return 2
	
	else:
		return 1
