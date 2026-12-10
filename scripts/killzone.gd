extends Area2D
	
func _on_body_entered(_body: Node2D) -> void:
	#restarts level on entry
	get_tree().call_deferred("reload_current_scene")
