extends Control
@onready var mic_audio: AudioStreamPlayer2D = $MicAudio
@onready var check_button: CheckButton = $CheckButton

var idx: int
var volume

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	idx = AudioServer.get_bus_index("MicAudio")
	check_button.button_pressed = GameState.mic
	mic_audio.playing = GameState.mic

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float):
	if mic_audio.playing:
		volume = AudioServer.get_bus_peak_volume_left_db(idx, 0)
		print(volume)

func _on_check_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		mic_audio.playing = true
		GameState.mic = true
	else:
		mic_audio.playing = false
		GameState.mic = false
