extends AudioStreamPlayer

@export var sound: Array[AudioStream]

func play_new() -> void:
	var aud = AudioStreamPlayer.new()
	aud.stream = sound.pick_random()
	aud.autoplay = true
	aud.volume_db = volume_db
	aud.pitch_scale = randf_range(0.9, 1.1)
	aud.finished.connect(aud.queue_free)
	get_parent().get_parent().add_child(aud)
