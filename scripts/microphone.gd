extends Control
@onready var check_button: CheckButton = $CheckButton
@onready var mic_audio: AudioStreamPlayer = $AudioStreamMic

var idx: int
var volume = -200
var effect: AudioEffectCapture

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#fetches last state of mic and grabs the audio bus for the mic
	mic_audio = $AudioStreamMic
	idx = AudioServer.get_bus_index("MicAudio")
	effect = AudioServer.get_bus_effect(idx, 0)
	GameState.mic = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float):
	#loads current mic output volume, in db
	volume = AudioServer.get_bus_peak_volume_left_db(idx, 0)
	print(volume)

func _on_check_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		mic_audio.playing = true
		GameState.mic = true
	else:
		mic_audio.playing = false
		GameState.mic = false
