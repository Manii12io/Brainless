extends Area2D

var game_manger: Node

func _ready() -> void:
	game_manger = get_node("/root/main/game_manger")

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("is_player"):
		game_manger.respawn()
