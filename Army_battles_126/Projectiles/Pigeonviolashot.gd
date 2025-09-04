extends Area2D

var speed = 3
var damaged = false
var player = 1
var sees = false
var sight = 200000
var distance
var nearestpos = Vector2(-100000,-100000)
var turnspeed = 2.5 / 0.01666666666
@export var coloring = Color(1,1,1)

func _ready():
	$Line2D.modulate = coloring
func _physics_process(delta):
	sees = false
	nearestpos = Vector2(-100000,-100000)
	distance = 100000
	for body in $Sight.get_overlapping_bodies():
		if body.get("player") and damaged == false:
			if body.player != player:
				if global_position.distance_to(body.global_position) < distance:
					distance = global_position.distance_to(body.global_position)
					nearestpos = body.global_position
	if nearestpos != Vector2(-100000,-100000):
		var current = rotation_degrees
		look_at(nearestpos)
		var destination = rotation_degrees
		rotation_degrees = current
		if destination < current and destination > 0 or destination < current and destination < 0:
			rotation_degrees -= turnspeed * delta
		if destination > current and destination < 0 or destination > current and destination > 0:
			rotation_degrees += turnspeed * delta
	if damaged == false:
		global_position += Vector2(speed,0).rotated(rotation)

func _on_body_entered(body):
	if body.get("player"):
		if damaged == false:
			if body.player == 1 and player == 2 or body.player == 2 and player == 1:
				damaged = true
				$AnimationPlayer.play("Hit")
				body.HP -= 1
				$Line2D.stop = true

func _on_timer_timeout():
	if damaged == false:
		$Line2D.stop = true
		damaged = true
		$AnimationPlayer.play("Hit")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
