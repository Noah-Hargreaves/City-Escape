extends StaticBody2D

@onready var player: CharacterBody2D = %Player
@onready var animation: AnimatedSprite2D = $Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	#changes to charged state when player is nearby
	var distance = position.distance_to(player.position)
	if distance <= 400:
		animation.play("Charged")
	else:
		animation.play("default")
