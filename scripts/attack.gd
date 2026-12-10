extends Area2D

@onready var microphone: Control = %Microphone
@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var player: CharacterBody2D = %"Player"
var attacking = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GameState.mic:
		var volume = microphone.volume
		if -18 < volume and volume < -3:
			attacking = true
			collision.set_deferred("disabled", false)
			position = player.position
			print(400 * (1 - ((volume + 3)/-15)))
			collision.shape.radius = 400 * (1 - ((volume + 3)/-15))
			queue_redraw()
		elif attacking:
			attacking = false
			collision.shape.radius = 0
			collision.set_deferred("disabled", true)
			queue_redraw()
	else:
		#loop for when attacking
		if attacking and collision.shape.radius <= 400:
			collision.shape.radius += delta * 800
			queue_redraw()
		#starts attack on button press from player's current location
		elif Input.is_action_just_pressed("Attack"):
			attacking = true
			position = player.position
			collision.set_deferred("disabled", false)
		#ends attack when reached max radius
		elif attacking:
			collision.set_deferred("disabled", true)
			collision.shape.radius = 0
			attacking = false
			queue_redraw()
	
func _draw():
	#draws red circle on collision box
	if attacking:
		draw_arc(Vector2.ZERO, collision.shape.radius, 0, TAU, 64, "FIREBRICK", 10)

func _on_body_entered(body: Node2D) -> void:
	#kill's any entity that enters collision
	body.queue_free()
