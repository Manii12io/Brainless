extends Area2D

var title = Node

func _ready() -> void:
	title = get_node("/root/main/text")

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("is_ball") == false:
		title.visible = true
		queue_free()
