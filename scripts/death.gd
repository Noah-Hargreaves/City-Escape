extends Node

func kill():
	print("you died")
	get_tree().call_deferred("reload_current_scene")

func _on_killzone_player_entered() -> void:
	kill()
