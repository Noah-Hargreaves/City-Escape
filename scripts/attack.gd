extends Area2D

@onready var microphone: Control = %Microphone
@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var player: CharacterBody2D = %"Player"
var attacking = false

func _process(delta: float) -> void:
	if GameState.mic:
		var volume = microphone.volume
		#creates attack radius proportional to decibel volume
		if -20 < volume and volume < 0:
			attacking = true
			collision.set_deferred("disabled", false)
			position = player.position
			collision.shape.radius = 200 * (1 - ((volume)/-20))
			queue_redraw()
		#makes sure attack disappears when no volume
		elif attacking:
			attacking = false
			collision.shape.radius = 0
			collision.set_deferred("disabled", true)
			queue_redraw()
	else:
		#attack is a circle which widens out to a max radius
		if attacking and collision.shape.radius <= 150:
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
