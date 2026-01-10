extends Area2D

var game_manger: Node

func _ready() -> void:
	game_manger = get_node("/root/main/game_manger")

func _on_body_entered(body):
	if body.has_method("is_ball"):
		game_manger.event_1()
		game_manger.is_playing = true
	else:
		pass
