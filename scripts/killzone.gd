extends Area2D

signal Player_Entered
	
func _on_body_entered(_body: Node2D) -> void:
	Player_Entered.emit()
