extends CharacterBody2D

var HP = 6
var maxHP = 6
var player = 1
var isshield = true

func _physics_process(delta):
	if HP < 0:
		get_parent().die()
