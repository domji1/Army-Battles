extends AudioStreamPlayer

@export var sounds: Array[AudioStream]
var index: int = -2

func _ready() -> void:
	play_next()

func play_next() -> void:
	index += 1
	
	if index == -1 or index >= sounds.size():
		sounds.shuffle()
		index = 0
		
	stream = sounds[index]
	play()

func _on_finished() -> void:
	play_next()
