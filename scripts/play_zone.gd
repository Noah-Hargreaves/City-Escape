extends Node2D

const SPEED = 700

var time_end = false

@onready var player: CharacterBody2D = %Player
@onready var timer: Timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#wait a bit before moving so player can read instructions/rest
	timer.start()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	#matches camera height movement with the player
	position.y = player.position.y

# Called every physics tick
func _physics_process(delta: float) -> void:
	if time_end:
		position.x += delta * SPEED

func _on_timer_timeout() -> void:
	time_end = true
