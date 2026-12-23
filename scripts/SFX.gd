extends Node

const SOUNDS = "res://assets/sfx/"
var last = {}

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func play(sound: String, volume = 0.0, pitch = 1.0):
	var path = SOUNDS + sound + ".wav"
	if ResourceLoader.exists(path):
		var now = Time.get_ticks_msec()
		if not now - last.get(sound, -1000) < 50:
			last[sound] = now
			var player = AudioStreamPlayer.new()
			player.stream = load(path)
			player.volume_db = volume
			player.pitch_scale = pitch * randf_range(0.95, 1.05)
			player.finished.connect(player.queue_free)
			add_child(player)
			player.play()
