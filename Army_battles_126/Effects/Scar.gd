extends Sprite2D

var player 
func _ready() -> void:
	player = get_parent().player

func _physics_process(delta: float) -> void:
	if get_parent().HP <= 0 or get_parent().player != player:
		get_parent().speed *= 1.5
		queue_free()

func _on_timer_timeout() -> void:
	get_parent().HP -= 1
	$Timer.start(5)
