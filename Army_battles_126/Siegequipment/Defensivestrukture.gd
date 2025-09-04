extends Node2D
@export var player = 1

func _ready() -> void:
	for child in get_children():
		child.player = player
