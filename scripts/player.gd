extends CharacterBody2D

@onready var animation: AnimatedSprite2D = $AnimatedSprite2D

const SPEED_LEFT = 300.0
const SPEED_RIGHT = 1400.0
const JUMP_VELOCITY = -1000.0

var used_double = false

func _physics_process(delta: float) -> void:
 
	# Handle jump and double jump
	if Input.is_action_just_pressed("Jump") and not used_double:
		if not is_on_floor():
			used_double = true
		velocity.y = JUMP_VELOCITY
	elif not is_on_floor():
		#longer jump if button is held
		#technically player can use to adjust fall acceleration
		#which is unintended but the effect is minor
		#so I won't bulk the code trying to fix it
		if Input.is_action_pressed("Jump"):
			velocity += get_gravity() * delta * 3
		else:
			velocity += get_gravity() * delta * 10

	#resets double jump
	if is_on_floor() and used_double:
		used_double = false
	
	var direction := Input.get_axis("Move_left", "Move_right")
	
	#animation
	if direction > 0:
		animation.flip_h = false
	elif direction < 0:
		animation.flip_h = true
	if is_on_floor():
		if direction == 0:
			animation.play("Idle")
		else:
			animation.play("Run")
	else:
		if used_double == false:
			animation.play("Jump")
		else:
			animation.play("Double Jump")
		
		
	#movement
	if direction < 0:
		velocity.x = direction * SPEED_LEFT
	elif direction:
		velocity.x = direction * SPEED_RIGHT
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED_RIGHT)

	move_and_slide()
