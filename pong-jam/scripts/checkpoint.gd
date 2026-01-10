extends Area2D

var player = Node

func free() -> void:
	player = get_node("/root/main/charcter")


func _on_body_entered(body: Node2D) -> void:
	if body.has_method("is_player"):
		body.last_checkpoint = global_position
