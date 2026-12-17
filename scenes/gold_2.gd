extends Area2D

@onready var game_manager: Node = %GameManager

func _on_body_entered(body: Node2D) -> void:
	print("1 more!")
	game_manager.add_gold()
	queue_free()
