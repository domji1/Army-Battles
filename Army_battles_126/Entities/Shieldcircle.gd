extends CharacterBody2D

var HP = 5
var maxHP = 5
var player = 1
var isshield = true

func _physics_process(delta):
	if HP < 0:
		HP = 0
